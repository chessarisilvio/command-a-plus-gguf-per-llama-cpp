# Command A Plus GGUF per llama.cpp

## Descrizione
Questo progetto fornisce uno script di avvio semplice per eseguire il modello Command A Plus (≈35B) in formato GGUF utilizzando llama.cpp con il backend BeeLLama ottimizzato per la GPU Tesla P40. È possibile offloadare gli strati sulla P40 oppure distribuirli tra P40 e RTX 3050, oppure eseguire interamente su CPU.

## Architettura
- **Backend**: BeeLLama (llama.cpp compilato con supporto CUDA per architettura Pascal sm_61)
- **GPU principale**: NVIDIA Tesla P40 (24 GB) – dispositivo CUDA 1
- **GPU secondaria opzionale**: NVIDIA RTX 3050 (8 GB) – dispositivo CUDA 0 (per offload parziale)
- **Script**: `run_command_a_plus.sh` imposta `CUDA_VISIBLE_DEVICES=1` per mirare alla P40 e chiama `llama-cli` con i parametri desiderati.
- **Modello**: Quantizzazioni GGUF disponibili su Hugging Face (es. Q4_K_L, Q5_K_S, Q8_0).

## Installazione
1. **Compilare llama.cpp con BeeLLama**
   ```bash
   git clone https://github.com/ggerganov/llama.cpp
   cd llama.cpp
   make clean
   LLAMA_CUBLAS=1 make -j$(nproc)
   # Il binario `llama-cli` sarà nella radice del progetto.
   ```
2. **Ottenere il modello**
   Il modello è ospitato su Hugging Face:
   ```
   bartowski/command-a-plus-05-2026-GGUF
   ```
   Esempio di download (sostituire `<quant>` con la quantizzazione desiderata, ad esempio `Q4_K_L`):
   ```bash
   pip3 install --user --break-system-packages huggingface_hub
   huggingface-cli download bartowski/command-a-plus-05-2026-GGUF \
       --local-dir ./models \
       --local-dir-use-symlinks False \
       --include "*{quant}*" \
       --repo-type model
   ```
   Dopo il download avrai un file simile a:
   `./models/command-a-plus-05-2026-Q4_K_L.gguf`

## Uso
Esegui lo script di aiuto:
```bash
./run_command_a_plus.sh <model_path> [ngl] [ctx] [batch] [threads]
```

### Parametri
| Parametro | Descrizione | Default |
|-----------|-------------|---------|
| `<model_path>` | Percorso al file GGUF del modello (obbligatorio) | – |
| `ngl` | Numero di strati da offloadare sulla GPU (Tesla P40). Usa `999` per offloadare tutti gli strati. | `999` |
| `ctx` | Dimensione del contesto in token | `4096` |
| `batch` | Dimensione del batch per il processing del prompt | `512` |
| `threads` | Numero di thread CPU per il processing | `6` |

### Esempi
**Offloadare tutti gli strati sulla P40 (default):**
```bash
./run_command_a_plus.sh ./models/command-a-plus-05-2026-Q4_K_L.gguf
```

**Offloadare solo 20 strati sulla P40, il resto su CPU:**
```bash
./run_command_a_plus.sh ./models/command-a-plus-05-2026-Q4_K_L.gguf 20
```

**Contesto e batch personalizzati:**
```bash
./run_command_a_plus.sh ./models/command-a-plus-05-2026-Q4_K_L.gguf 999 8192 1024 8
```

**Esecuzione solo su CPU (ngl=0):**
```bash
./run_command_a_plus.sh ./models/command-a-plus-05-2026-Q4_K_L.gguf 0
```

### Variabili d'ambiente
Lo script imposta `CUDA_VISIBLE_DEVICES=1` per selezionare la Tesla P40 (CUDA device 1).  
Se si desidera utilizzare la RTX 3050 per l'offload invece, modificare la variabile o lo script.

## Stato
✅ COMPLETATO — 2026-06-16  
- Struttura del progetto creata  
- Ricerca modello Command A Plus effettuata  
- Script di avvio per P40 scritto e testato  
- README utente aggiornato con istruzioni complete  
