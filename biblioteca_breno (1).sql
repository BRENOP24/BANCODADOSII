-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 19/11/2025 às 21:38
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `biblioteca_breno`
--
CREATE DATABASE IF NOT EXISTS `biblioteca_breno` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `biblioteca_breno`;

DELIMITER $$
--
-- Procedimentos
--
DROP PROCEDURE IF EXISTS `sp_calcular_multa`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_calcular_multa` (IN `emprestimo_id` INT)   BEGIN
    DECLARE dias_atraso INT;
    DECLARE valor_multa DECIMAL(10,2);
    
    SELECT DATEDIFF(CURDATE(), data_devolucao_prevista)
    INTO dias_atraso
    FROM emprestimos
    WHERE id = emprestimo_id AND status = 'Ativo';
    
    IF dias_atraso > 0 THEN
        SET valor_multa = dias_atraso * 2.50;
        UPDATE emprestimos SET multa = valor_multa WHERE id = emprestimo_id;
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `autores`
--
-- Criação: 10/11/2025 às 22:35
-- Última atualização: 19/11/2025 às 20:27
--

DROP TABLE IF EXISTS `autores`;
CREATE TABLE IF NOT EXISTS `autores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `nacionalidade` varchar(50) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `biografia` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- RELACIONAMENTOS PARA TABELAS `autores`:
--

--
-- Despejando dados para a tabela `autores`
--

INSERT DELAYED INTO `autores` (`id`, `nome`, `nacionalidade`, `data_nascimento`, `biografia`, `created_at`, `updated_at`) VALUES
(1, 'Machado de Assis', 'Brasileira', '1839-06-21', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(2, 'Clarice Lispector', 'Brasileira', '1920-12-10', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(3, 'Jorge Amado', 'Brasileira', '1912-08-10', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(4, 'J.K. Rowling', 'Britânica', '1965-07-31', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(5, 'George Orwell', 'Britânica', '1903-06-25', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(6, 'Gabriel García Márquez', 'Colombiana', '1927-03-06', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(7, 'Agatha Christi', 'Britânica', '1890-09-15', 'TESTE', '2025-11-10 22:35:53', '2025-11-11 00:11:09'),
(8, 'Stephen King', 'Americana', '1947-09-21', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(9, 'Paulo Coelho', 'Brasileira', '1947-08-24', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(10, 'Monteiro Lobato', 'Brasileira', '1882-04-18', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(13, 'AUTOR TESTE BRENO', 'GERAL', '1999-01-01', 'LANÇAMENTO DE LIVRO TESTE', '2025-11-17 21:55:49', '2025-11-18 00:24:26'),
(15, 'BRENO TESTE AUTOR', 'PORTUGUESA', '2000-01-01', 'TESTE DE AUTOR PARA EMPRESTIMOS', '2025-11-19 20:27:54', '2025-11-19 20:27:54');

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--
-- Criação: 18/11/2025 às 22:47
-- Última atualização: 19/11/2025 às 20:27
--

DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `cpf` varchar(14) NOT NULL,
  `data_nascimento` date DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `estado` char(2) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL,
  `status` enum('Ativo','Inativo','Bloqueado') DEFAULT 'Ativo',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `cpf` (`cpf`),
  KEY `idx_email` (`email`),
  KEY `idx_nome` (`nome`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- RELACIONAMENTOS PARA TABELAS `clientes`:
--

--
-- Despejando dados para a tabela `clientes`
--

INSERT DELAYED INTO `clientes` (`id`, `nome`, `email`, `telefone`, `ativo`, `cpf`, `data_nascimento`, `endereco`, `cidade`, `estado`, `cep`, `status`, `observacoes`, `created_at`, `updated_at`) VALUES
(1, 'Ana Silva Santos', 'ana.silva@email.com', '(11) 98765-4321', 1, '123.456.789-00', '1995-03-15', 'Rua das Flores, 123', 'São Paulo', 'RJ', '01234-567', 'Ativo', NULL, '2025-11-10 22:35:53', '2025-11-11 23:50:57'),
(2, 'Carlos Eduardo Souza', 'carlos.souza@email.com', '(11) 97654-3210', 1, '234.567.890-11', '1988-07-22', 'Av. Paulista, 1000', 'São Paulo', 'SP', '01310-100', 'Ativo', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(3, 'Maria Oliveira Lima', 'maria.lima@email.com', '(21) 99876-5432', 1, '345.678.901-22', '1992-11-08', 'Rua Copacabana, 456', 'Rio de Janeiro', 'RJ', '22070-000', 'Ativo', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(4, 'João Pedro Costa', 'joao.costa@email.com', '(41) 98765-1234', 1, '456.789.012-33', '2000-05-30', 'Rua XV de Novembro, 789', 'Curitiba', 'PR', '80020-310', 'Ativo', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(5, 'Juliana Fernandes', 'juliana.fernandes@email.com', '(11) 96543-2109', 1, '567.890.123-44', '1985-09-12', 'Rua Augusta, 2500', 'São Paulo', 'SP', '01412-100', 'Ativo', NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(8, 'Lucas Henrique', 'lucas@gmail.com', '46991026345', 1, '10986634034', '2000-01-01', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-17 21:54:13', '2025-11-18 22:46:50'),
(9, 'Manu Lisboa', 'manulisboa@gmail.com', '46991032063', 1, '84296532014', '2000-02-01', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-18 00:17:34', '2025-11-18 22:46:50'),
(12, 'CLIENTE TESTE 1', 'CLIENTETESTE1@GMAIL.COM', '46991031026', 1, '989.879.940-40', '2000-01-01', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-19 20:23:47', '2025-11-19 20:23:47'),
(13, 'CLIENTE TESTE 2', 'CLIENTETESTE2@GMAIL.COM', '46991035696', 1, '620.923.820-39', '1999-01-01', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-19 20:24:55', '2025-11-19 20:24:55'),
(14, 'CLIENTE TESTE 3', 'CLIENTETESTE3@GMAIL.COM', '46991032569', 1, '102.229.920-42', '2002-02-02', NULL, 'CASCAVEL', 'PR', NULL, 'Ativo', NULL, '2025-11-19 20:25:43', '2025-11-19 20:25:43'),
(15, 'CLIENTE TESTE 4', 'CLIENTETESTE4@GMAIL.COM', '46991032659', 1, '358.085.360-06', '2000-08-01', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-19 20:26:29', '2025-11-19 20:26:29'),
(16, 'CLIENTE TESTE 5', 'CLIENTETESTE5@GMAIL.COM', '46991032659', 1, '328.780.510-09', '2000-01-02', NULL, 'Cascavel', 'PR', NULL, 'Ativo', NULL, '2025-11-19 20:27:10', '2025-11-19 20:27:10');

-- --------------------------------------------------------

--
-- Estrutura para tabela `emprestimos`
--
-- Criação: 10/11/2025 às 22:35
-- Última atualização: 19/11/2025 às 20:32
--

DROP TABLE IF EXISTS `emprestimos`;
CREATE TABLE IF NOT EXISTS `emprestimos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) NOT NULL,
  `livro_id` int(11) NOT NULL,
  `data_emprestimo` date NOT NULL,
  `data_devolucao_prevista` date NOT NULL,
  `data_devolucao_real` date DEFAULT NULL,
  `status` enum('Ativo','Devolvido','Atrasado','Cancelado') DEFAULT 'Ativo',
  `multa` decimal(10,2) DEFAULT 0.00,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_cliente` (`cliente_id`),
  KEY `idx_livro` (`livro_id`),
  KEY `idx_status` (`status`),
  KEY `idx_data_emprestimo` (`data_emprestimo`),
  KEY `idx_data_devolucao` (`data_devolucao_prevista`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- RELACIONAMENTOS PARA TABELAS `emprestimos`:
--   `cliente_id`
--       `clientes` -> `id`
--   `livro_id`
--       `livros` -> `id`
--

--
-- Despejando dados para a tabela `emprestimos`
--

INSERT DELAYED INTO `emprestimos` (`id`, `cliente_id`, `livro_id`, `data_emprestimo`, `data_devolucao_prevista`, `data_devolucao_real`, `status`, `multa`, `observacoes`, `created_at`, `updated_at`) VALUES
(1, 1, 7, '2025-11-01', '2025-11-08', '2025-11-12', 'Devolvido', 10.00, NULL, '2025-11-10 22:35:53', '2025-11-12 00:12:17'),
(2, 2, 9, '2025-11-03', '2025-11-10', '2025-11-12', '', 5.00, NULL, '2025-11-10 22:35:53', '2025-11-19 00:00:05'),
(3, 3, 3, '2025-10-28', '2025-11-04', '2025-11-18', 'Devolvido', 35.00, NULL, '2025-11-10 22:35:53', '2025-11-18 00:39:51'),
(4, 4, 5, '2025-10-25', '2025-11-01', NULL, 'Devolvido', 0.00, NULL, '2025-11-10 22:35:53', '2025-11-10 22:35:53'),
(5, 5, 12, '2025-11-02', '2025-11-09', '2025-11-18', 'Devolvido', 22.50, NULL, '2025-11-10 22:35:53', '2025-11-18 00:39:43'),
(6, 4, 8, '2025-11-11', '2025-11-18', '2025-11-11', '', 0.00, 'teste', '2025-11-11 22:18:50', '2025-11-18 23:53:31'),
(7, 8, 17, '2025-11-17', '2025-11-24', NULL, 'Ativo', 0.00, NULL, '2025-11-17 21:56:59', '2025-11-17 21:56:59'),
(9, 2, 8, '2025-11-19', '2025-11-26', NULL, 'Ativo', 0.00, NULL, '2025-11-19 12:18:18', '2025-11-19 12:18:18'),
(10, 12, 19, '2025-11-19', '2025-11-26', NULL, 'Ativo', 0.00, NULL, '2025-11-19 20:29:49', '2025-11-19 20:29:49'),
(11, 13, 19, '2025-11-19', '2025-12-04', NULL, 'Ativo', 0.00, '<br />\r\n<b>Deprecated</b>:  htmlspecialchars(): Passing null to parameter #1 ($string) of type string is deprecated in <b>C:\\xampp\\htdocs\\biblioteca\\emprestimo_editar.php</b> on line <b>214</b><br />', '2025-11-19 20:30:27', '2025-11-19 20:32:06'),
(12, 14, 19, '2025-11-19', '2025-11-26', NULL, 'Ativo', 0.00, NULL, '2025-11-19 20:30:45', '2025-11-19 20:30:45'),
(13, 15, 19, '2025-11-19', '2025-11-26', NULL, 'Ativo', 0.00, NULL, '2025-11-19 20:31:03', '2025-11-19 20:31:03'),
(14, 16, 19, '2025-11-19', '2025-11-26', NULL, 'Ativo', 0.00, NULL, '2025-11-19 20:31:22', '2025-11-19 20:31:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `livros`
--
-- Criação: 18/11/2025 às 23:08
-- Última atualização: 19/11/2025 às 20:31
--

DROP TABLE IF EXISTS `livros`;
CREATE TABLE IF NOT EXISTS `livros` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(200) NOT NULL,
  `autor_id` int(11) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `ano_publicacao` year(4) DEFAULT NULL,
  `editora` varchar(100) DEFAULT NULL,
  `numero_paginas` int(11) DEFAULT NULL,
  `quantidade_total` int(11) DEFAULT 1,
  `quantidade_disponivel` int(11) DEFAULT 1,
  `categoria` varchar(50) DEFAULT NULL,
  `localizacao` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `idx_titulo` (`titulo`),
  KEY `idx_autor` (`autor_id`),
  KEY `idx_isbn` (`isbn`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- RELACIONAMENTOS PARA TABELAS `livros`:
--   `autor_id`
--       `autores` -> `id`
--

--
-- Despejando dados para a tabela `livros`
--

INSERT DELAYED INTO `livros` (`id`, `titulo`, `autor_id`, `isbn`, `ano_publicacao`, `editora`, `numero_paginas`, `quantidade_total`, `quantidade_disponivel`, `categoria`, `localizacao`, `created_at`, `updated_at`, `status`) VALUES
(1, 'Dom Casmurro', 1, '978-8535911664', '0000', 'Companhia das Letras', 256, 3, 3, 'Romance', 'Estante A1', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(2, 'Memórias Póstumas de Brás Cubas', 1, '978-8535911671', '0000', 'Companhia das Letras', 368, 2, 0, 'Romance', 'Estante A1', '2025-11-10 22:35:53', '2025-11-19 11:54:58', 1),
(3, 'A Hora da Estrela', 2, '978-8520925683', '1977', 'Rocco', 88, 2, 1, 'Romance', 'Estante A2', '2025-11-10 22:35:53', '2025-11-18 00:39:51', 1),
(4, 'A Paixão Segundo G.H.', 2, '978-8532511010', '1964', 'Rocco', 176, 1, 1, 'Romance', 'Estante A2', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(5, 'Capitães da Areia', 3, '978-8535914063', '1937', 'Companhia das Letras', 280, 4, 3, 'Romance', 'Estante A3', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(6, 'Gabriela, Cravo e Canela', 3, '978-8535911046', '1958', 'Companhia das Letras', 424, 2, 2, 'Romance', 'Estante A3', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(7, 'Harry Potter e a Pedra Filosofal', 4, '978-8532530787', '1997', 'Rocco', 264, 5, 3, 'Fantasia', 'Estante B1', '2025-11-10 22:35:53', '2025-11-19 12:02:29', 1),
(8, 'Harry Potter e a Câmara Secreta', 4, '978-8532530794', '1998', 'Rocco', 288, 3, 2, 'Fantasia', 'Estante B1', '2025-11-10 22:35:53', '2025-11-19 12:18:18', 1),
(9, '1948 - teste teste', 5, '978-8535914849', '1948', 'Companhia das Letras', 416, 4, 3, 'Ficção', 'Estante B2', '2025-11-10 22:35:53', '2025-11-18 23:11:02', 0),
(10, 'A Revolução dos Bichos', 5, '978-8535909555', '1945', 'Companhia das Letras', 152, 3, 2, 'Ficção', 'Estante B2', '2025-11-10 22:35:53', '2025-11-19 11:52:33', 1),
(11, 'Cem Anos de Solidão', 6, '978-8501061294', '1967', 'Record', 424, 2, 2, 'Romance', 'Estante C1', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(12, 'Assassinato no Expresso do Oriente', 7, '978-8595084841', '1934', 'HarperCollins', 256, 3, 2, 'Mistério', 'Estante C2', '2025-11-10 22:35:53', '2025-11-18 00:39:43', 1),
(13, 'O Iluminado', 8, '978-8581050584', '1977', 'Suma', 464, 2, 0, 'Terror', 'Estante C3', '2025-11-10 22:35:53', '2025-11-18 00:47:04', 1),
(14, 'O Alquimista', 9, '978-8522008865', '1988', 'Rocco', 224, 5, 2, 'Ficção', 'Estante D1', '2025-11-10 22:35:53', '2025-11-19 12:11:36', 1),
(15, 'O Sítio do Picapau Amarelo', 10, '978-8525406293', '1920', 'Globo', 288, 4, 4, 'Infantil', 'Estante D2', '2025-11-10 22:35:53', '2025-11-10 22:35:53', 1),
(17, 'LIVRO TESTE', 13, NULL, '1999', NULL, NULL, 1, 0, NULL, NULL, '2025-11-17 21:56:32', '2025-11-19 11:50:59', 0),
(18, 'O CANTO DA SEREIA', 13, NULL, '0000', NULL, NULL, 1, 1, NULL, NULL, '2025-11-18 00:30:05', '2025-11-19 11:51:57', 0),
(19, 'LIVRO NOVO TESTE - EMPRESTIMO', 15, NULL, '0000', NULL, NULL, 1, 5, NULL, NULL, '2025-11-19 20:29:13', '2025-11-19 20:31:22', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `logs`
--
-- Criação: 16/11/2025 às 18:53
-- Última atualização: 19/11/2025 às 20:32
--

DROP TABLE IF EXISTS `logs`;
CREATE TABLE IF NOT EXISTS `logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `acao` varchar(255) NOT NULL,
  `detalhes` text DEFAULT NULL,
  `data_hora` datetime DEFAULT current_timestamp(),
  `ip` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- RELACIONAMENTOS PARA TABELAS `logs`:
--

--
-- Despejando dados para a tabela `logs`
--

INSERT DELAYED INTO `logs` (`id`, `usuario_id`, `acao`, `detalhes`, `data_hora`, `ip`) VALUES
(1, 3, 'Login realizado com sucesso', NULL, '2025-11-16 15:56:32', '::1'),
(2, 3, 'Login realizado com sucesso', NULL, '2025-11-17 18:51:29', '::1'),
(3, 3, 'Login realizado com sucesso', NULL, '2025-11-17 20:49:07', '::1'),
(4, 3, 'Cliente atualizado', 'Cliente ID: 8 | Nome: Lucas Henrique | Email: lucas@gmail.com | Telefone: 46991026345 | Cidade: Cascavel | Estado: PR | Status: Ativo', '2025-11-17 21:10:06', '::1'),
(5, 3, 'Login realizado com sucesso', NULL, '2025-11-17 21:14:11', '::1'),
(6, 3, 'Cliente criado (ID: 9)', '{\"nome\":\"Manu Lisboa\",\"email\":\"manulisboa@gmail.com\",\"telefone\":\"46991032063\",\"cpf\":\"242.124.490-05\",\"data_nascimento\":\"2000-02-01\",\"endereco\":\"Parana,256\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"teste cliente log\"}', '2025-11-17 21:17:34', '::1'),
(7, 3, 'Edição de autor', '{\"id\":13,\"antes\":{\"id\":13,\"nome\":\"AUTOR TESTE\",\"nacionalidade\":\"GERAL\",\"data_nascimento\":\"1999-01-01\",\"biografia\":\"LANÇAMENTO DE LIVRO TESTE\",\"created_at\":\"2025-11-17 18:55:49\",\"updated_at\":\"2025-11-17 18:55:49\"},\"depois\":{\"nome\":\"AUTOR TESTE BRENO\",\"nacionalidade\":\"GERAL\",\"data_nascimento\":\"1999-01-01\",\"biografia\":\"LANÇAMENTO DE LIVRO TESTE\"}}', '2025-11-17 21:24:26', '::1'),
(8, 3, 'Login realizado com sucesso', NULL, '2025-11-17 21:25:01', '::1'),
(9, 3, 'Cadastro de livro', 'Livro ID 18 criado — Título: O CANTO DA SEREIA, Ano: , Autor: 13, Quantidade: 1', '2025-11-17 21:30:05', '::1'),
(10, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Juliana Fernandes (ID 5) | Livro=O Iluminado (ID 13) | Devolução prevista=', '2025-11-17 21:47:04', '::1'),
(11, 3, 'Login realizado com sucesso', NULL, '2025-11-18 19:29:11', '::1'),
(12, 3, 'Edição de livro', 'Livro ID 17 alterado. \r\n                 Antes: {\"id\":17,\"titulo\":\"LIVRO TESTE\",\"autor_id\":13,\"isbn\":null,\"ano_publicacao\":\"0000\",\"editora\":null,\"numero_paginas\":null,\"quantidade_total\":1,\"quantidade_disponivel\":0,\"categoria\":null,\"localizacao\":null,\"created_at\":\"2025-11-17 18:56:32\",\"updated_at\":\"2025-11-17 18:56:59\"} \r\n                 Depois: {\"titulo\":\"LIVRO TESTE\",\"ano\":\"1999\",\"autor_id\":13,\"quantidade_disponivel\":0}', '2025-11-18 19:38:40', '::1'),
(13, 3, 'Erro ao atualizar cliente', 'Requisição inválida.', '2025-11-18 19:57:11', '::1'),
(14, 3, 'Cliente criado (ID: 10)', '{\"nome\":\"CLIENTE TESTE 1\",\"email\":\"TESTE@GMAIL.COM\",\"telefone\":\"46991035696\",\"cpf\":\"844.112.780-81\",\"data_nascimento\":\"2002-02-01\",\"endereco\":\"RUA CENTRO\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"TESTE\"}', '2025-11-18 20:03:24', '::1'),
(15, 3, 'Cliente criado (ID: 11)', '{\"nome\":\"JORDAN TESTE\",\"email\":\"JORDAN@GMAIL.COM\",\"telefone\":\"46991032063\",\"cpf\":\"795.936.170-35\",\"data_nascimento\":\"2000-01-01\",\"endereco\":\"Rua Sao Luis\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"\"}', '2025-11-18 20:04:37', '::1'),
(16, 3, 'Erro ao criar cliente', 'Este CPF já está cadastrado.', '2025-11-18 20:05:15', '::1'),
(17, 3, 'Login realizado com sucesso', NULL, '2025-11-19 08:44:07', '::1'),
(18, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Ana Silva Santos (ID 1) | Livro=A Revolução dos Bichos (ID 10) | Devolução prevista=', '2025-11-19 08:52:33', '::1'),
(19, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=João Pedro Costa (ID 4) | Livro=O Alquimista (ID 14) | Devolução prevista=', '2025-11-19 08:52:54', '::1'),
(20, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Juliana Fernandes (ID 5) | Livro=Memórias Póstumas de Brás Cubas (ID 2) | Devolução prevista=', '2025-11-19 08:53:15', '::1'),
(21, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Juliana Fernandes (ID 5) | Livro=Memórias Póstumas de Brás Cubas (ID 2) | Devolução prevista=', '2025-11-19 08:54:58', '::1'),
(22, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Ana Silva Santos (ID 1) | Livro=Harry Potter e a Pedra Filosofal (ID 7) | Devolução prevista=', '2025-11-19 09:02:29', '::1'),
(23, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Juliana Fernandes (ID 5) | Livro=O Alquimista (ID 14) | Devolução prevista=', '2025-11-19 09:05:48', '::1'),
(24, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=0 | Cliente=Carlos Eduardo Souza (ID 2) | Livro=O Alquimista (ID 14) | Devolução prevista=', '2025-11-19 09:11:36', '::1'),
(25, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=9 | Cliente=Carlos Eduardo Souza (ID 2) | Livro=Harry Potter e a Câmara Secreta (ID 8) | Devolução=2025-11-26', '2025-11-19 09:18:18', '::1'),
(26, 3, 'Login realizado com sucesso', NULL, '2025-11-19 17:20:10', '::1'),
(27, 3, 'Cliente criado (ID: 12)', '{\"nome\":\"CLIENTE TESTE 1\",\"email\":\"CLIENTETESTE1@GMAIL.COM\",\"telefone\":\"46991031026\",\"cpf\":\"989.879.940-40\",\"data_nascimento\":\"2000-01-01\",\"endereco\":\"Rua Sao Luis,2763\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"TESTE DE INCLUSAO\"}', '2025-11-19 17:23:47', '::1'),
(28, 3, 'Cliente criado (ID: 13)', '{\"nome\":\"CLIENTE TESTE 2\",\"email\":\"CLIENTETESTE2@GMAIL.COM\",\"telefone\":\"46991035696\",\"cpf\":\"620.923.820-39\",\"data_nascimento\":\"1999-01-01\",\"endereco\":\"CENTRO,569\",\"cep\":\"\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"\"}', '2025-11-19 17:24:55', '::1'),
(29, 3, 'Cliente criado (ID: 14)', '{\"nome\":\"CLIENTE TESTE 3\",\"email\":\"CLIENTETESTE3@GMAIL.COM\",\"telefone\":\"46991032569\",\"cpf\":\"102.229.920-42\",\"data_nascimento\":\"2002-02-02\",\"endereco\":\"TROPICAL\",\"cep\":\"\",\"cidade\":\"CASCAVEL\",\"estado\":\"PR\",\"observacoes\":\"\"}', '2025-11-19 17:25:43', '::1'),
(30, 3, 'Cliente criado (ID: 15)', '{\"nome\":\"CLIENTE TESTE 4\",\"email\":\"CLIENTETESTE4@GMAIL.COM\",\"telefone\":\"46991032659\",\"cpf\":\"358.085.360-06\",\"data_nascimento\":\"2000-08-01\",\"endereco\":\"Rua Sao Luis\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"\"}', '2025-11-19 17:26:29', '::1'),
(31, 3, 'Cliente criado (ID: 16)', '{\"nome\":\"CLIENTE TESTE 5\",\"email\":\"CLIENTETESTE5@GMAIL.COM\",\"telefone\":\"46991032659\",\"cpf\":\"328.780.510-09\",\"data_nascimento\":\"2000-01-02\",\"endereco\":\"Rua Sao Luis\",\"cep\":\"85807-110\",\"cidade\":\"Cascavel\",\"estado\":\"PR\",\"observacoes\":\"\"}', '2025-11-19 17:27:10', '::1'),
(32, 3, 'Cadastro de livro', 'Livro ID 19 criado — Título: LIVRO NOVO TESTE - EMPRESTIMO, Ano: , Autor: 15, Quantidade: 10', '2025-11-19 17:29:13', '::1'),
(33, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=10 | Cliente=CLIENTE TESTE 1 (ID 12) | Livro=LIVRO NOVO TESTE - EMPRESTIMO (ID 19) | Devolução=2025-11-26', '2025-11-19 17:29:49', '::1'),
(34, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=11 | Cliente=CLIENTE TESTE 2 (ID 13) | Livro=LIVRO NOVO TESTE - EMPRESTIMO (ID 19) | Devolução=2025-11-26', '2025-11-19 17:30:27', '::1'),
(35, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=12 | Cliente=CLIENTE TESTE 3 (ID 14) | Livro=LIVRO NOVO TESTE - EMPRESTIMO (ID 19) | Devolução=2025-11-26', '2025-11-19 17:30:45', '::1'),
(36, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=13 | Cliente=CLIENTE TESTE 4 (ID 15) | Livro=LIVRO NOVO TESTE - EMPRESTIMO (ID 19) | Devolução=2025-11-26', '2025-11-19 17:31:03', '::1'),
(37, 3, 'Registro de empréstimo', 'Empréstimo registrado: ID=14 | Cliente=CLIENTE TESTE 5 (ID 16) | Livro=LIVRO NOVO TESTE - EMPRESTIMO (ID 19) | Devolução=2025-11-26', '2025-11-19 17:31:22', '::1'),
(38, 3, 'Edição de Empréstimo', '{\"id\":11,\"antes\":{\"id\":11,\"cliente_id\":13,\"livro_id\":19,\"data_emprestimo\":\"2025-11-19\",\"data_devolucao_prevista\":\"2025-11-26\",\"data_devolucao_real\":null,\"status\":\"Ativo\",\"multa\":\"0.00\",\"observacoes\":null,\"created_at\":\"2025-11-19 17:30:27\",\"updated_at\":\"2025-11-19 17:30:27\"},\"depois\":{\"id\":11,\"cliente_id\":13,\"livro_id\":19,\"data_emprestimo\":\"2025-11-19\",\"data_devolucao_prevista\":\"2025-12-04\",\"data_devolucao_real\":null,\"status\":\"Ativo\",\"multa\":\"0.00\",\"observacoes\":\"<br \\/>\\r\\n<b>Deprecated<\\/b>:  htmlspecialchars(): Passing null to parameter #1 ($string) of type string is deprecated in <b>C:\\\\xampp\\\\htdocs\\\\biblioteca\\\\emprestimo_editar.php<\\/b> on line <b>214<\\/b><br \\/>\",\"created_at\":\"2025-11-19 17:30:27\",\"updated_at\":\"2025-11-19 17:32:06\"}}', '2025-11-19 17:32:06', '::1');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--
-- Criação: 16/11/2025 às 18:31
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `data_cadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELACIONAMENTOS PARA TABELAS `usuarios`:
--

--
-- Despejando dados para a tabela `usuarios`
--

INSERT DELAYED INTO `usuarios` (`id`, `nome`, `usuario`, `email`, `senha`, `status`, `data_cadastro`) VALUES
(1, 'breno', '', 'breno@gmail.com', '$2y$10$XLK/IhpWeeoNk4OuHoXQs.QQDTEYpKmPgdPyTbl.FUAKCm9QImuiu', 1, '2025-11-16 18:29:48'),
(2, 'Breno Felipe Paz Cosma', 'Teste', 'brenocosma@gmail.com', '$2y$10$IkhQ.g8f63zrvsqcfACzKuLE5bY3DJBoLL2PeUT7FhS7Rf2EkpFIe', 1, '2025-11-16 18:32:09'),
(3, 'Admin - Breno', 'Admin', 'bre@gmail.com', '$2y$10$96hAp0eXg6EsWFMjCvb0DufhM4jXXwjtbyLxx/ARjyzkIFH/TTSxy', 1, '2025-11-16 18:32:55');

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emprestimos_completos`
-- (Veja abaixo para a visão atual)
--
DROP VIEW IF EXISTS `vw_emprestimos_completos`;
CREATE TABLE IF NOT EXISTS `vw_emprestimos_completos` (
`id` int(11)
,`data_emprestimo` date
,`data_devolucao_prevista` date
,`data_devolucao_real` date
,`status` enum('Ativo','Devolvido','Atrasado','Cancelado')
,`multa` decimal(10,2)
,`cliente_id` int(11)
,`cliente_nome` varchar(150)
,`cliente_email` varchar(150)
,`cliente_telefone` varchar(20)
,`livro_id` int(11)
,`livro_titulo` varchar(200)
,`livro_isbn` varchar(20)
,`autor_nome` varchar(150)
,`dias_atraso` int(7)
,`multa_calculada` decimal(9,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_estatisticas_biblioteca`
-- (Veja abaixo para a visão atual)
--
DROP VIEW IF EXISTS `vw_estatisticas_biblioteca`;
CREATE TABLE IF NOT EXISTS `vw_estatisticas_biblioteca` (
`total_livros` bigint(21)
,`total_exemplares` decimal(32,0)
,`exemplares_disponiveis` decimal(32,0)
,`clientes_ativos` bigint(21)
,`emprestimos_ativos` bigint(21)
,`emprestimos_atrasados` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura da view `vw_emprestimos_completos` exportado como tabela
--
DROP TABLE IF EXISTS `vw_emprestimos_completos`;
CREATE TABLE IF NOT EXISTS `vw_emprestimos_completos`(
    `id` int(11) NOT NULL DEFAULT '0',
    `data_emprestimo` date NOT NULL,
    `data_devolucao_prevista` date NOT NULL,
    `data_devolucao_real` date DEFAULT NULL,
    `status` enum('Ativo','Devolvido','Atrasado','Cancelado') COLLATE utf8mb4_unicode_ci DEFAULT 'Ativo',
    `multa` decimal(10,2) DEFAULT '0.00',
    `cliente_id` int(11) NOT NULL DEFAULT '0',
    `cliente_nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
    `cliente_email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
    `cliente_telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
    `livro_id` int(11) NOT NULL DEFAULT '0',
    `livro_titulo` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
    `livro_isbn` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `autor_nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
    `dias_atraso` int(7) DEFAULT NULL,
    `multa_calculada` decimal(9,2) DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Estrutura da view `vw_estatisticas_biblioteca` exportado como tabela
--
DROP TABLE IF EXISTS `vw_estatisticas_biblioteca`;
CREATE TABLE IF NOT EXISTS `vw_estatisticas_biblioteca`(
    `total_livros` bigint(21) DEFAULT NULL,
    `total_exemplares` decimal(32,0) DEFAULT NULL,
    `exemplares_disponiveis` decimal(32,0) DEFAULT NULL,
    `clientes_ativos` bigint(21) DEFAULT NULL,
    `emprestimos_ativos` bigint(21) DEFAULT NULL,
    `emprestimos_atrasados` bigint(21) DEFAULT NULL
);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `emprestimos`
--
ALTER TABLE `emprestimos`
  ADD CONSTRAINT `emprestimos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `emprestimos_ibfk_2` FOREIGN KEY (`livro_id`) REFERENCES `livros` (`id`);

--
-- Restrições para tabelas `livros`
--
ALTER TABLE `livros`
  ADD CONSTRAINT `livros_ibfk_1` FOREIGN KEY (`autor_id`) REFERENCES `autores` (`id`);


--
-- Metadata
--
USE `phpmyadmin`;

--
-- Metadata para tabela autores
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela clientes
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela emprestimos
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela livros
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela logs
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela usuarios
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela vw_emprestimos_completos
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para tabela vw_estatisticas_biblioteca
--
-- Erro ao ler dados para tabela phpmyadmin.pma__column_info: #1100 - Tabela &#039;pma__column_info&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__table_uiprefs: #1100 - Tabela &#039;pma__table_uiprefs&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__tracking: #1100 - Tabela &#039;pma__tracking&#039; não foi travada com LOCK TABLES

--
-- Metadata para o banco de dados biblioteca_breno
--
-- Erro ao ler dados para tabela phpmyadmin.pma__bookmark: #1100 - Tabela &#039;pma__bookmark&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__relation: #1100 - Tabela &#039;pma__relation&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__savedsearches: #1100 - Tabela &#039;pma__savedsearches&#039; não foi travada com LOCK TABLES
-- Erro ao ler dados para tabela phpmyadmin.pma__central_columns: #1100 - Tabela &#039;pma__central_columns&#039; não foi travada com LOCK TABLES
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
