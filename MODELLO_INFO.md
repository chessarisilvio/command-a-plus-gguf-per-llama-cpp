# Informazioni sul modello Command A Plus GGUF

## Descrizione
Command A Plus è un modello linguistico di circa 35 B parametri, disponibile in formato GGUF per l'uso con llama.cpp.

## Versioni e quantizzazioni disponibili
- Repository Hugging Face: `bartowski/command-a-plus-05-2026-GGUF`
- Quantizzazioni offerte (esempi):
  - Q3_K_XL
  - Q4_K_L
  - Q5_K_S
  - Q8_0 (per embeddings e output weights)
- Le quantizzazioni variano in dimensione file e qualità; Q4_K_L è un buon equilibrio per VRAM limitata.

## Dimensione approssimativa dei file GGUF
- Q3_K_XL: ~18 GB
- Q4_K_L: ~22 GB
- Q5_K_S: ~26 GB
- Q8_0: ~35 GB (solitamente usato solo per alcuni tensor)

## Licenza
Il modello deriva da Command A Plus; la licenza è quella originale del modello (verificare nella pagina Hugging Face del repo). Solitamente permette uso commerciale e modifiche, ma è necessario controllare il file LICENSE nel repository.

## Fonti principali
- Hugging Face: https://huggingface.co/bartowski/command-a-plus-05-2026-GGUF
- Documentazione llama.cpp per GGUF: https://github.com/ggerganov/llama.cpp#gguf-quantization
- Eventuali annunci ufficiali del modello Command A Plus (sito del produttore o blog).

## Note per l'uso su Tesla P40 (24 GB)
- Con quantizzazione Q4_K_L il modello entra in circa 22 GB, lasciando spazio per il contesto e overhead.
- È possibile offloadare alcuni layer sulla GPU RTX 3050 (8 GB) se necessario, oppure eseguire interamente sulla P40.
- Si consiglia di testare con diversi valori di `-ngl` (numero di layer offloadati) per ottimizzare le prestazioni.

## Aggiornamenti
Le informazioni sono state raccolte il 2026-06-16 tramite WebSearch.