#!/bin/bash
# Setup environment variables for the Financial Multi-Agent System

echo "Setting up environment variables..."
echo ""

# Google API Key
if [ -z "${GOOGLE_API_KEY:-}" ]; then
  echo "GOOGLE_API_KEY is not set. Run: export GOOGLE_API_KEY=<your key>" >&2
  return 1 2>/dev/null || exit 1
fi
export GOOGLE_API_KEY
export GOOGLE_MODEL=gemini-2.5-flash

# UI Configuration
export UI_MODE=live

# Retrieval Configuration
export ENABLE_RETRIEVAL=true
export REQUIRE_SOURCES=true

# API Configuration
export API_URL=http://localhost:8000

echo "✅ Environment variables set:"
echo "  - GOOGLE_API_KEY: (set)"
echo "  - GOOGLE_MODEL: $GOOGLE_MODEL"
echo "  - UI_MODE: $UI_MODE"
echo "  - ENABLE_RETRIEVAL: $ENABLE_RETRIEVAL"
echo ""
echo "To use these variables, run:"
echo "  source setup_env.sh"
echo ""
echo "Or create a .env file with:"
echo "  GOOGLE_API_KEY=your_google_api_key_here"
echo "  GOOGLE_MODEL=gemini-2.5-flash"
echo "  UI_MODE=live"
echo "  ENABLE_RETRIEVAL=true"
echo "  REQUIRE_SOURCES=true"
