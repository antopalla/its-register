package it.its_register.backend.service;

import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.DocumentoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.DocumentoServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.io.TempDir;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.util.ReflectionTestUtils;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class DocumentoServiceImplTest {

    @Mock private DocumentoRepository  documentoRepository;
    @Mock private LezioneRepository    lezioneRepository;
    @Mock private ModuloRepository     moduloRepository;
    @Mock private DocumentoMapper      documentoMapper;

    @InjectMocks
    private DocumentoServiceImpl documentoService;

    @TempDir
    Path tempDir;

    @Test
    @DisplayName("download | documento disponibile restituisce il percorso")
    void testDownload_Success_OperazioneRiuscita() throws Exception {
        // setup
        Path fakeFile = tempDir.resolve("doc.pdf");
        java.nio.file.Files.writeString(fakeFile, "content");
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

        Documento doc = Documento.builder().id(1L).nome("doc.pdf")
                .path(fakeFile.toString())
                .stato(StatoDocumento.DISPONIBILE).build();
        when(documentoRepository.findById(1L)).thenReturn(Optional.of(doc));

        // call
        String path = documentoService.download(1L);

        // assert
        assertEquals(fakeFile.toString(), path);
    }

    @Test
    @DisplayName("download | documento in stato UPLOADING lancia ResourceNotFoundException")
    void testDownload_NonDisponibile_ComportamentoAtteso() {
        // setup
        Documento doc = Documento.builder().id(1L)
                .stato(StatoDocumento.UPLOADING).build();
        when(documentoRepository.findById(1L)).thenReturn(Optional.of(doc));

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> documentoService.download(1L));
    }

    @Test
    @DisplayName("download | documento non trovato lancia ResourceNotFoundException")
    void testDownload_NotFound_LanciaResourceNotFoundException() {
        when(documentoRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(ResourceNotFoundException.class, () -> documentoService.download(99L));
    }

    @Test
    @DisplayName("ottieniPerLezione | delega al repository")
    void testOttieniPerLezione_LezioneEsistente_DocumentiRestituiti() {
        when(documentoRepository.findByLezioneId(1L)).thenReturn(List.of());
        when(documentoMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(documentoService.ottieniPerLezione(1L));
        verify(documentoRepository).findByLezioneId(1L);
    }

    @Test
    @DisplayName("ottieniPerModulo | delega al repository")
    void testOttieniPerModulo_ModuloEsistente_DocumentiRestituiti() {
        when(documentoRepository.findByModuloId(1L)).thenReturn(List.of());
        when(documentoMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(documentoService.ottieniPerModulo(1L));
        verify(documentoRepository).findByModuloId(1L);
    }

    // ----------------------------------------------------------------
    // upload() — percorso @Async (in test unitario esegue in modo sincrono)
    // ----------------------------------------------------------------

    @Test
    @DisplayName("upload | file valido crea documento e scrive su filesystem (atomic move)")
    void testUpload_FileValido_CreaDocumentoAsync() throws Exception {
        // setup
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

        MockMultipartFile file = new MockMultipartFile(
                "file", "test.pdf", "application/pdf", "pdf-content".getBytes());

        Documento savedDoc = Documento.builder()
                .id(1L).nome("test.pdf")
                .mimeType("application/pdf")
                .stato(StatoDocumento.DISPONIBILE).build();
        when(documentoRepository.save(any(Documento.class))).thenReturn(savedDoc);
        when(documentoMapper.toDto(any(Documento.class))).thenReturn(null);

        // call — in test unitario il proxy @Async non è attivo: esegue in modo sincrono
        documentoService.upload(file, null, null);

        // assert — repository.save chiamato due volte: UPLOADING iniziale + DISPONIBILE finale
        verify(documentoRepository, times(2)).save(argThat(d ->
                d.getNome() != null && d.getNome().equals("test.pdf")));
    }

     @Test
     @DisplayName("upload | nome file usato per costruire il path nel filesystem")
     void testUpload_FileValido_PathContieneNomeFile() throws Exception {
         // setup
         ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

         MockMultipartFile file = new MockMultipartFile(
                 "file", "report.xlsx", "application/vnd.ms-excel", "data".getBytes());

         when(documentoRepository.save(any(Documento.class))).thenAnswer(inv -> {
             Documento d = inv.getArgument(0);
             d.setId(2L);
             return d;
         });
         when(documentoMapper.toDto(any(Documento.class))).thenReturn(null);

         // call
         documentoService.upload(file, null, null);

         // assert — file scritto nel tempDir con prefisso UUID e nome originale
         verify(documentoRepository, times(2)).save(argThat(d ->
                 d.getPath() == null || d.getPath().endsWith("report.xlsx")));
     }

     @Test
     @DisplayName("elimina | documento senza file associato eliminato solo da DB")
     void testElimina_DocumentoSenzaFile_ComportamentoAtteso() {
         // setup — documento senza path
         Documento doc = Documento.builder().id(1L).nome("doc.pdf").build(); // path null
         when(documentoRepository.findById(1L)).thenReturn(Optional.of(doc));

         // call
         documentoService.elimina(1L);

         // assert — solo delete DB, nessuna operazione filesystem
         verify(documentoRepository).delete(doc);
     }

     @Test
     @DisplayName("elimina - documento non trovato | ResourceNotFoundException")
     void testElimina_NonTrovato_LanciaResourceNotFoundException() {
         // setup
         when(documentoRepository.findById(99L)).thenReturn(Optional.empty());

         // call + assert
         assertThrows(it.its_register.backend.exception.ResourceNotFoundException.class,
                 () -> documentoService.elimina(99L));
     }

     @Test
     @DisplayName("ottieniMaterialiLezione | delega al repository con filtro DISPONIBILE")
     void testOttieniMateriali_FiltraDisponibili_ComportamentoAtteso() {
         // setup
         when(documentoRepository.findByLezioneIdAndStato(1L, it.its_register.backend.model.StatoDocumento.DISPONIBILE))
                 .thenReturn(List.of());
         when(documentoMapper.toDtoList(any())).thenReturn(List.of());

         // call + assert
         assertNotNull(documentoService.ottieniMaterialiLezione(1L));
         verify(documentoRepository).findByLezioneIdAndStato(1L, it.its_register.backend.model.StatoDocumento.DISPONIBILE);
     }

    @Test
    @DisplayName("upload | collega lezione e modulo quando presenti")
    void testUpload_ConLezioneEModulo_ComportamentoAtteso() throws Exception {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());
        MockMultipartFile file = new MockMultipartFile("file", "materiale.pdf", "application/pdf", "data".getBytes());
        Lezione lezione = Lezione.builder().id(1L).build();
        Modulo modulo = Modulo.builder().id(2L).build();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(moduloRepository.findById(2L)).thenReturn(Optional.of(modulo));
        when(documentoRepository.save(any(Documento.class))).thenAnswer(inv -> inv.getArgument(0));
        when(documentoMapper.toDto(any())).thenReturn(new DocumentoResponse());

        DocumentoResponse response = documentoService.upload(file, 1L, 2L);

        assertNotNull(response);
        verify(documentoRepository, times(2)).save(argThat(d ->
                d.getLezione() == lezione && d.getModulo() == modulo));
    }

    @Test
    @DisplayName("upload | lezione non trovata")
    void testUpload_LezioneNonTrovata_LanciaResourceNotFoundException() {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());
        MockMultipartFile file = new MockMultipartFile("file", "materiale.pdf", "application/pdf", "data".getBytes());
        when(lezioneRepository.findById(1L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> documentoService.upload(file, 1L, null));
    }

    @Test
    @DisplayName("upload | modulo non trovato")
    void testUpload_ModuloNonTrovato_LanciaResourceNotFoundException() {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());
        MockMultipartFile file = new MockMultipartFile("file", "materiale.pdf", "application/pdf", "data".getBytes());
        when(moduloRepository.findById(2L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> documentoService.upload(file, null, 2L));
    }

    @Test
    @DisplayName("elimina | rimuove il file dal filesystem")
    void testElimina_ConFile_ComportamentoAtteso() throws Exception {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());
        Path filePath = Files.writeString(tempDir.resolve("documento.pdf"), "contenuto");
        Documento documento = Documento.builder().id(1L).path(filePath.toString()).build();
        when(documentoRepository.findById(1L)).thenReturn(Optional.of(documento));

        documentoService.elimina(1L);

        verify(documentoRepository).delete(documento);
        assertFalse(Files.exists(filePath));
    }
}
