cask "ai-voice-interconnector" do
  version "0.53.1"
  sha256 "76e06a36bbfffffb30dde4fb4855e70b6004d7cdda9f06367b5822c749e5a9fe"

  url "https://github.com/CristianRojas-SoftwareEngineer/AI-Voice-InterConnector/releases/download/v#{version}/ai-voice-interconnector-#{version}-arm64-macos.tar.gz"
  name "AI Voice-InterConnector"
  desc "Voz con IA 100% local: transcripción, clonación de voz y traducción de voz a voz"
  homepage "https://github.com/CristianRojas-SoftwareEngineer/AI-Voice-InterConnector"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  binary "ai-voice-interconnector"

  zap trash: [
    "~/Library/Caches/ai-voice-interconnector/models",
    "~/Library/Application Support/ai-voice-interconnector",
    "~/.cache/huggingface/hub/models--CristianRojaas--opus-mt-tc-big-es-en-ct2-int8",
    "~/.cache/huggingface/hub/models--CristianRojaas--opus-mt-tc-big-en-es-ct2-int8",
    "~/.cache/huggingface/hub/models--CristianRojaas--parakeet-tdt-0.6b-v3-onnx-int8",
    "~/.cache/huggingface/hub/models--CristianRojaas--dpdfnet8-48khz-hr-onnx",
    "~/.cache/huggingface/hub/models--CristianRojaas--qwen3-tts-12hz-0.6b-base",
    "~/.cache/huggingface/hub/models--CristianRojaas--silero-vad-v6.3-onnx",
  ]

  caveats <<~EOS
    Los modelos de voz (traduccion, sintesis, clonado de voz, transcripcion y deteccion de voz; unos 3,7 GB)
    no vienen incluidos:
    descargalos una sola vez con:
      ai-voice-interconnector setup

    Licencia: MPL-2.0. El aviso de disponibilidad del codigo fuente (MPL-2.0
    seccion 3.2) y las atribuciones de terceros viajan dentro del archivo
    instalado:
      #{staged_path}/SOURCE-OFFER.md
      #{staged_path}/THIRD-PARTY-LICENSES.md
  EOS
end
