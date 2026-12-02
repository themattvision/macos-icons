//
//  AgentWorkerSetupPrompt.swift
//  MacOS Icons
//
//  Il testo operativo che l'utente invia al proprio agente per configurare
//  il Worker personale senza dover seguire istruzioni tecniche nell'app.
//

import Foundation

enum AgentWorkerSetupPrompt {
    static let text = """
    Configura MacOS Icons sul mio Mac. Procedi in autonomia:

    1. Usa il Worker incluso nel repository https://github.com/themattvision/macos-icons, nella cartella worker/.
    2. Pubblicalo nel mio account Cloudflare già autenticato.
    3. Configura MACOSICONS_API_KEY in modo sicuro:
       - Se puoi controllare un browser autenticato, apri https://macosicons.com/developers e completa il flusso ufficiale per ottenere la chiave API personale. Puoi usare qualsiasi integrazione browser disponibile, per esempio Claude in Chrome, ChatGPT in Chrome o Aside.
       - Se non ho un account, guidami o completa la registrazione nella UI. Fermati e chiedimi di intervenire solo per consenso ai termini, verifica email, password, 2FA, pagamento o qualunque passaggio che richieda una mia decisione personale.
       - Appena la chiave è disponibile, impostala direttamente come secret MACOSICONS_API_KEY del Worker. Non mostrarla nella risposta, non inserirla in chat, log, file, repository o client macOS.
       - Se non hai accesso al browser o non puoi completare un passaggio personale, apri il link indicato e chiedimi la chiave soltanto dopo che l'ho ottenuta.
    4. Genera un CLIENT_AUTH_TOKEN lungo e casuale, salvalo come secret del Worker e non committarlo.
    5. Pubblica il Worker e verifica GET /health con Authorization: Bearer <CLIENT_AUTH_TOKEN>.
    6. Quando è tutto pronto, rispondimi soltanto con questi due valori, uno per riga:
    WORKER_URL: https://...
    CLIENT_AUTH_TOKEN: ...

    Non modificare il codice dell’app macOS.
    """
}
