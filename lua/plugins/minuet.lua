-- Completion por IA local dentro do menu do blink.cmp (source 'minuet' em blink.lua).
-- Backend: llama-server (launchd com.llama.server, ver docs/recipes/llama-server.md) na porta 11435.
return {
    'milanglacier/minuet-ai.nvim',
    config = function()
        require('minuet').setup {
            provider = 'openai_fim_compatible',
            n_completions = 1, -- 1 é o recomendado p/ modelos locais
            context_window = 2048, -- caracteres de contexto; subir se o hardware aguentar
            request_timeout = 3, -- segundos; mantenha igual a timeout_ms/1000 do provider no blink.lua
            provider_options = {
                openai_fim_compatible = {
                    api_key = 'TERM', -- nome de uma env var qualquer definida; o llama-server local não exige chave
                    name = 'llama',
                    end_point = 'http://localhost:11435/v1/completions',
                    model = 'PLACEHOLDER', -- o modelo é fixado no launch do servidor
                    optional = {
                        max_tokens = 56,
                        top_p = 0.9,
                        stop = { '\n\n' },
                    },
                    template = {
                        -- o llama.cpp não aceita `suffix`: monta os tokens FIM do Qwen2.5-Coder na mão
                        -- (se trocar de modelo, estes tokens mudam)
                        prompt = function(context_before_cursor, context_after_cursor, _)
                            return '<|fim_prefix|>' .. context_before_cursor
                                .. '<|fim_suffix|>' .. context_after_cursor
                                .. '<|fim_middle|>'
                        end,
                        suffix = false,
                    },
                },
            },
        }
    end,
}
