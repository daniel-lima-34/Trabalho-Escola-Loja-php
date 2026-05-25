-- =====================================================================
-- 1. ESTRUTURA CORE: USUÁRIOS, AUTENTICAÇÃO E PERMISSÕES
-- =====================================================================

CREATE TABLE IF NOT EXISTS `niveis_acesso` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `senha` VARCHAR(255) NOT NULL,
  `nivel_acesso_id` INT NOT NULL,
  `data_cadastro` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`nivel_acesso_id`) REFERENCES `niveis_acesso`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `clientes_perfis` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL UNIQUE,
  `cpf` VARCHAR(14) UNIQUE,
  `telefone` VARCHAR(20),
  `data_nascimento` DATE,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `enderecos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `titulo` VARCHAR(50) NOT NULL, -- Ex: Casa, Trabalho
  `cep` VARCHAR(9) NOT NULL,
  `logradouro` VARCHAR(255) NOT NULL,
  `numero` VARCHAR(20) NOT NULL,
  `complemento` VARCHAR(100),
  `bairro` VARCHAR(100) NOT NULL,
  `cidade` VARCHAR(100) NOT NULL,
  `estado` CHAR(2) NOT NULL,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 2. INFRAESTRUTURA DE PRODUTOS E CATÁLOGO (ESTILO PUNK/STREETWEAR)
-- =====================================================================

CREATE TABLE IF NOT EXISTS `categorias` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(100) NOT NULL UNIQUE,
  `slug` VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `colecoes` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(100) NOT NULL, -- Ex: "Drop 01 - Cyberpunk Tokyo"
  `descricao` TEXT,
  `data_lancamento` DATE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `produtos_servicos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(255) NOT NULL,
  `descricao` TEXT,
  `preco` DECIMAL(10, 2) NOT NULL,
  `categoria_id` INT NOT NULL,
  `colecao_id` INT,
  `ativo` BOOLEAN DEFAULT TRUE,
  FOREIGN KEY (`categoria_id`) REFERENCES `categorias`(`id`),
  FOREIGN KEY (`colecao_id`) REFERENCES `colecoes`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `produtos_imagens` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `produto_id` INT NOT NULL,
  `caminho_url` VARCHAR(255) NOT NULL,
  `principal` BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (`produto_id`) REFERENCES `produtos_servicos`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `grades_tamanhos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `sigla` VARCHAR(10) NOT NULL UNIQUE, -- Ex: PP, P, M, G, GG, XG, Oversized
  `descricao` VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `grades_cores` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(50) NOT NULL, -- Ex: Preto Cyber, Vermelho Punk
  `codigo_hex` CHAR(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 3. ESTOQUE E LOGÍSTICA
-- =====================================================================

CREATE TABLE IF NOT EXISTS `produtos_variacoes` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `produto_id` INT NOT NULL,
  `tamanho_id` INT NOT NULL,
  `cor_id` INT NOT NULL,
  `sku` VARCHAR(100) UNIQUE NOT NULL, -- Código identificador de estoque
  FOREIGN KEY (`produto_id`) REFERENCES `produtos_servicos`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`tamanho_id`) REFERENCES `grades_tamanhos`(`id`),
  FOREIGN KEY (`cor_id`) REFERENCES `grades_cores`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `estoque` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `variacao_id` INT NOT NULL UNIQUE,
  `quantidade` INT NOT NULL DEFAULT 0,
  `quantidade_minima` INT DEFAULT 5,
  FOREIGN KEY (`variacao_id`) REFERENCES `produtos_variacoes`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `fornecedores` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `razao_social` VARCHAR(255) NOT NULL,
  `cnpj` VARCHAR(18) UNIQUE NOT NULL,
  `email` VARCHAR(255),
  `telefone` VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `movimentacoes_estoque` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `variacao_id` INT NOT NULL,
  `tipo` ENUM('Entrada', 'Saida') NOT NULL,
  `quantidade` INT NOT NULL,
  `motivo` VARCHAR(255),
  `data_movimentacao` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`variacao_id`) REFERENCES `produtos_variacoes`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 4. FLUXO DE VENDAS E PEDIDOS
-- =====================================================================

CREATE TABLE IF NOT EXISTS `status_pedido` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `status` VARCHAR(50) NOT NULL UNIQUE -- Ex: Pendente, Pago, Enviado, Entregue
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metodos_pagamento` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(50) NOT NULL UNIQUE -- Ex: Cartão de Crédito, Pix, Boleto
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pedidos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `status_id` INT NOT NULL,
  `metodo_pagamento_id` INT NOT NULL,
  `endereco_entrega_id` INT NOT NULL,
  `data_pedido` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `total_produtos` DECIMAL(10,2) NOT NULL,
  `valor_frete` DECIMAL(10,2) NOT NULL,
  `total_geral` DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`),
  FOREIGN KEY (`status_id`) REFERENCES `status_pedido`(`id`),
  FOREIGN KEY (`metodo_pagamento_id`) REFERENCES `metodos_pagamento`(`id`),
  FOREIGN KEY (`endereco_entrega_id`) REFERENCES `enderecos`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `itens_pedido` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `pedido_id` INT NOT NULL,
  `variacao_id` INT NOT NULL,
  `quantidade` INT NOT NULL,
  `preco_unitario` DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (`pedido_id`) REFERENCES `pedidos`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`variacao_id`) REFERENCES `produtos_variacoes`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `transacoes_pagamento` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `pedido_id` INT NOT NULL UNIQUE,
  `codigo_transacao` VARCHAR(255) NOT NULL, -- ID do Gateway de pagamento
  `status_transacao` VARCHAR(100) NOT NULL,
  `data_atualizacao` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`pedido_id`) REFERENCES `pedidos`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 5. LOGÍSTICA E TRANSPORTE
-- =====================================================================

CREATE TABLE IF NOT EXISTS `transportadoras` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nome` VARCHAR(100) NOT NULL,
  `tempo_estimado_medio` VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `envios` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `pedido_id` INT NOT NULL UNIQUE,
  `transportadora_id` INT NOT NULL,
  `codigo_rastreio` VARCHAR(100),
  `data_envio` DATETIME,
  `data_entrega_efetiva` DATETIME,
  FOREIGN KEY (`pedido_id`) REFERENCES `pedidos`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 6. INTERATIVIDADE, MARKETING E FIDELIZAÇÃO
-- =====================================================================

CREATE TABLE IF NOT EXISTS `carrinho_compras` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `variacao_id` INT NOT NULL,
  `quantidade` INT NOT NULL DEFAULT 1,
  UNIQUE KEY `usuario_variacao` (`usuario_id`, `variacao_id`),
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`variacao_id`) REFERENCES `produtos_variacoes`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `lista_favoritos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `produto_id` INT NOT NULL,
  UNIQUE KEY `usuario_produto` (`usuario_id`, `produto_id`),
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`produto_id`) REFERENCES `produtos_servicos`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `avaliacoes_produtos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `produto_id` INT NOT NULL,
  `nota` INT NOT NULL CHECK (`nota` BETWEEN 1 AND 5),
  `comentario` TEXT,
  `data_avaliacao` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`),
  FOREIGN KEY (`produto_id`) REFERENCES `produtos_servicos`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `cupons_desconto` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `codigo` VARCHAR(50) NOT NULL UNIQUE,
  `tipo` ENUM('Porcentagem', 'ValorFixo') NOT NULL,
  `valor` DECIMAL(10,2) NOT NULL,
  `data_expiracao` DATE NOT NULL,
  `ativo` BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `newsletter_inscritos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `data_inscricao` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- 7. SUPORTE, ATENDIMENTO E AUDITORIA
-- =====================================================================

CREATE TABLE IF NOT EXISTS `suporte_tickets` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `assunto` VARCHAR(150) NOT NULL,
  `status` ENUM('Aberto', 'Em_Atendimento', 'Resolvido', 'Fechado') DEFAULT 'Aberto',
  `data_criacao` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `suporte_mensagens` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `ticket_id` INT NOT NULL,
  `usuario_id` INT NOT NULL, -- Pode ser o cliente ou o admin que respondeu
  `mensagem` TEXT NOT NULL,
  `enviado_em` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`ticket_id`) REFERENCES `suporte_tickets`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `logs_sistema` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT,
  `acao` VARCHAR(255) NOT NULL,
  `tabela_afetada` VARCHAR(100),
  `data_hora` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `historico_precos` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `produto_id` INT NOT NULL,
  `preco_antigo` DECIMAL(10,2) NOT NULL,
  `preco_novo` DECIMAL(10,2) NOT NULL,
  `data_alteracao` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`produto_id`) REFERENCES `produtos_servicos`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;