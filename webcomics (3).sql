-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 10/12/2026 às 23:20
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
-- Banco de dados: `webcomics`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacoes`
--

CREATE TABLE `avaliacoes` (
  `ID_avaliacao` int(11) NOT NULL,
  `Usuario_ID` int(11) NOT NULL,
  `Obras_ID` int(11) NOT NULL,
  `Estrelas` tinyint(4) NOT NULL CHECK (`Estrelas` between 1 and 5),
  `Data_Avaliacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `capitulos`
--

CREATE TABLE `capitulos` (
  `ID_capitulo` int(11) NOT NULL,
  `obras_ID` int(11) NOT NULL,
  `titulos` varchar(150) DEFAULT NULL,
  `ordem` int(11) NOT NULL,
  `imagens` longtext NOT NULL,
  `status` enum('rascunho','publicado') NOT NULL DEFAULT 'rascunho',
  `curtidas` int(11) NOT NULL DEFAULT 0,
  `data_publicacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `capitulos`
--

INSERT INTO `capitulos` (`ID_capitulo`, `obras_ID`, `titulos`, `ordem`, `imagens`, `status`, `curtidas`, `data_publicacao`) VALUES
(6, 1, 'Capítulo 1 — Primeiros Passos na Calçada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(7, 1, 'Capítulo 2 — Onde a Rua Espera', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(8, 3, 'Capítulo 1 — A Barraca que Não Fecha', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(9, 3, 'Capítulo 2 — Quem Tenta Sair', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(10, 4, 'Capítulo 1 — Murmúrios na Margem', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(11, 4, 'Capítulo 2 — A Fofoca da Prefeita', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(12, 5, 'Capítulo 1 — Cartas no Vento', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(13, 5, 'Capítulo 2 — O Peso da Mensagem', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(14, 6, 'Capítulo 1 — Decolagem entre Nuvens', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(15, 6, 'Capítulo 2 — Rotas Secretas', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(16, 7, 'Capítulo 1 — Frequência Baixa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(17, 7, 'Capítulo 2 — Quem Segue o Som', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(18, 8, 'Capítulo 1 — Primeiro Acorde', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(19, 8, 'Capítulo 2 — A Música que Prevê', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(20, 9, 'Capítulo 1 — Beta Fechado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(21, 9, 'Capítulo 2 — Bug na Realidade', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(22, 10, 'Capítulo 1 — Continuar?', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(23, 10, 'Capítulo 2 — Créditos Incompletos', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(24, 11, 'Capítulo 1 — Primeira Runa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(25, 11, 'Capítulo 2 — Páginas que Queimam', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(26, 12, 'Capítulo 1 — Eco na Sala', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(27, 12, 'Capítulo 2 — Lição Repetida', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(28, 13, 'Capítulo 1 — Rascunho sem Destino', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(29, 13, 'Capítulo 2 — A Carta que Sobrou', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(30, 14, 'Capítulo 1 — Segunda de Novo', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(31, 14, 'Capítulo 2 — O Ciclo da Semana', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(32, 15, 'Capítulo 1 — Download do Feitiço', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(33, 15, 'Capítulo 2 — Atualização Maldita', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(34, 16, 'Capítulo 1 — Sobre as Telhas', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(35, 16, 'Capítulo 2 — Prata ao Luar', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(36, 17, 'Capítulo 1 — Semente no Concreto', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(37, 17, 'Capítulo 2 — Colheita Improvável', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(38, 18, 'Capítulo 1 — Ponto Final', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(39, 18, 'Capítulo 2 — Passageiros da Madrugada', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(40, 19, 'Capítulo 1 — Ping sem Resposta', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(41, 19, 'Capítulo 2 — Processos Fantasma', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(42, 20, 'Capítulo 1 — Código no Peito', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(43, 20, 'Capítulo 2 — Acesso Root', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(44, 21, 'Capítulo 1 — Chamada Perdida', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(45, 21, 'Capítulo 2 — O Último Toque', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(46, 22, 'Capítulo 1 — Pasta Confidencial', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(47, 22, 'Capítulo 2 — Página 13', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(48, 23, 'Capítulo 1 — O Nó Inicial', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(49, 23, 'Capítulo 2 — Fio que Puxa o Destino', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(50, 24, 'Capítulo 1 — Nome de Registro', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(51, 24, 'Capítulo 2 — Quem Eu Era', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(52, 25, 'Capítulo 1 — Forno Aceso', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(53, 25, 'Capítulo 2 — O Sabor que Resta', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(54, 26, 'Capítulo 1 — Convite na Mesa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(55, 26, 'Capítulo 2 — Quase no Altar', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(56, 27, 'Capítulo 1 — Primeiro Treino', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(57, 27, 'Capítulo 2 — Suor de Verão', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(58, 28, 'Capítulo 1 — Portão do Parque', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(59, 28, 'Capítulo 2 — Sombras à Meia-noite', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(60, 29, 'Capítulo 1 — Desembarque', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(61, 29, 'Capítulo 2 — O Botão Proibido', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(62, 30, 'Capítulo 1 — Bolso Apertado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(63, 30, 'Capítulo 2 — Dragão Miniatura', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(64, 31, 'Capítulo 1 — Maré Baixa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(65, 31, 'Capítulo 2 — O que a Concha Guarda', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(66, 32, 'Capítulo 1 — Névoa na Estrada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(67, 32, 'Capítulo 2 — Luz que Engana', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(68, 33, 'Capítulo 1 — Ata da Reunião', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(69, 33, 'Capítulo 2 — Voto Empatado', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(70, 34, 'Capítulo 1 — Problema de Elite', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(71, 34, 'Capítulo 2 — Solução de Mentira', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(72, 35, 'Capítulo 1 — Caminho entre Lanças', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(73, 35, 'Capítulo 2 — O Jardim Defendido', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(74, 36, 'Capítulo 1 — Cinzas no Trono', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(75, 36, 'Capítulo 2 — Coroa que Queima', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(76, 37, 'Capítulo 1 — Entre Cactos', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(77, 37, 'Capítulo 2 — Túmulo Seco', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(78, 38, 'Capítulo 1 — Pó no Horizonte', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(79, 38, 'Capítulo 2 — O Sol que Desce', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(80, 39, 'Capítulo 1 — Café da Manhã Estranho', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(81, 39, 'Capítulo 2 — Geleia de Outro Mundo', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(82, 40, 'Capítulo 1 — Reunião com RH', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(83, 40, 'Capítulo 2 — Chefe de Outro Planeta', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(84, 41, 'Capítulo 1 — Aperto de Mão', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(85, 41, 'Capítulo 2 — Cláusula Invisível', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(86, 42, 'Capítulo 1 — Depois do Expediente', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(87, 42, 'Capítulo 2 — Hora Extra Eterna', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(88, 43, 'Capítulo 1 — Item por Item', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(89, 43, 'Capítulo 2 — O que Falta na Lista', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(90, 44, 'Capítulo 1 — Chegada à Praia', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(91, 44, 'Capítulo 2 — Domingo que Não Acaba', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(92, 45, 'Capítulo 1 — Luz Carmim', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(93, 45, 'Capítulo 2 — Noite que Morde', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(94, 46, 'Capítulo 1 — Cortina Entreaberta', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(95, 46, 'Capítulo 2 — Vozes no Casarão', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(96, 47, 'Capítulo 1 — Primeira Ruína', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(97, 47, 'Capítulo 2 — O Colecionador', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(98, 48, 'Capítulo 1 — Rumo ao Sul', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(99, 48, 'Capítulo 2 — Mapa Rasgado', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(100, 49, 'Capítulo 1 — Notas da Atualização', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(101, 49, 'Capítulo 2 — Patch que Quebra Tudo', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(102, 50, 'Capítulo 1 — Férias Forçadas', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(103, 50, 'Capítulo 2 — NPC Fora de Missão', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(104, 51, 'Capítulo 1 — Prova na Lousa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(105, 51, 'Capítulo 2 — Resposta em Branco', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(106, 52, 'Capítulo 1 — Último Verão', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(107, 52, 'Capítulo 2 — Terceiro Ano', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(108, 53, 'Capítulo 1 — Banco de Reservas', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(109, 53, 'Capítulo 2 — Entrando em Campo', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(110, 54, 'Capítulo 1 — Volta de Aquecimento', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(111, 54, 'Capítulo 2 — Linha de Chegada', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(112, 55, 'Capítulo 1 — Vidro da Vitrine', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(113, 55, 'Capítulo 2 — O que Está à Venda', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(114, 56, 'Capítulo 1 — 3:33', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(115, 56, 'Capítulo 2 — O que Acorda cedo demais', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(116, 57, 'Capítulo 1 — Plantão da Madrugada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(117, 57, 'Capítulo 2 — Receita sem Nome', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(118, 58, 'Capítulo 1 — Olhos Abertos', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(119, 58, 'Capítulo 2 — Clube dos Insones', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(120, 59, 'Capítulo 1 — Fone no Ouvido', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(121, 59, 'Capítulo 2 — Faixa Escondida', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(122, 60, 'Capítulo 1 — Carteirinha Escolar', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(123, 60, 'Capítulo 2 — Nós Duas', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(124, 61, 'Capítulo 1 — Troca de Pele', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(125, 61, 'Capítulo 2 — Quem Usa o Rosto', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(126, 62, 'Capítulo 1 — Sala de Exposição', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(127, 62, 'Capítulo 2 — Objeto Fora do Lugar', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(128, 63, 'Capítulo 1 — Microfone Aberto', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(129, 63, 'Capítulo 2 — Voz sem Corpo', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(130, 64, 'Capítulo 1 — Sintonizando', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(131, 64, 'Capítulo 2 — Estática na AM 1300', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(132, 65, 'Capítulo 1 — Mesa Posta', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(133, 65, 'Capítulo 2 — Segredo de Família', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(134, 66, 'Capítulo 1 — Senha da Fila', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(135, 66, 'Capítulo 2 — Pão Quente e Fofoca', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(136, 67, 'Capítulo 1 — Destinatário em Branco', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(137, 67, 'Capítulo 2 — Remetente Desconhecido', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(138, 68, 'Capítulo 1 — Escada para o Subsolo', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(139, 68, 'Capítulo 2 — Livro Proibido', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(140, 69, 'Capítulo 1 — Convite Recusado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(141, 69, 'Capítulo 2 — Sala Vazia', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(142, 70, 'Capítulo 1 — Máscara da Heroína', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(143, 70, 'Capítulo 2 — Anti-herói', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(144, 71, 'Capítulo 1 — Mesa da Janela', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(145, 71, 'Capítulo 2 — Conversas no Balcão', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(146, 72, 'Capítulo 1 — Teste de Elenco', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(147, 72, 'Capítulo 2 — Papel Trocado', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(148, 73, 'Capítulo 1 — Tatame Molhado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(149, 73, 'Capítulo 2 — Golpe na Chuva', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(150, 74, 'Capítulo 1 — Lâmina Fria', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(151, 74, 'Capítulo 2 — Corte Zero', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(152, 75, 'Capítulo 1 — Tampa do Poço', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(153, 75, 'Capítulo 2 — Eco no Fundo', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(154, 76, 'Capítulo 1 — Boletim de Ocorrência', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(155, 76, 'Capítulo 2 — Cidade Pequena', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(156, 77, 'Capítulo 1 — Fuso Horário', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(157, 77, 'Capítulo 2 — Hora Zero', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(158, 78, 'Capítulo 1 — 17 de Julho', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(159, 78, 'Capítulo 2 — O Dia se Repete', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(160, 79, 'Capítulo 1 — Planejamento Anual', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(161, 79, 'Capítulo 2 — Meta que Não Fecha', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(162, 80, 'Capítulo 1 — Cubículo 12', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(163, 80, 'Capítulo 2 — Reunião sem Pauta', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(164, 81, 'Capítulo 1 — Ingrediente Trocado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(165, 81, 'Capítulo 2 — Efeito Colateral', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(166, 82, 'Capítulo 1 — Aula de Salto', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(167, 82, 'Capítulo 2 — Sapo no Quadro', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(168, 83, 'Capítulo 1 — Estação Lotada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(169, 83, 'Capítulo 2 — Voz no Túnel', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(170, 84, 'Capítulo 1 — Onda no Concreto', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(171, 84, 'Capítulo 2 — Pedido à Rainha do Mar', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(172, 85, 'Capítulo 1 — Moldura Antiga', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(173, 85, 'Capítulo 2 — Olhos no Retrato', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(174, 86, 'Capítulo 1 — Mesa de Domingo', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(175, 86, 'Capítulo 2 — Conversa depois do Café', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(176, 87, 'Capítulo 1 — Espelho Atrasado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(177, 87, 'Capítulo 2 — Reflexo que Não Bate', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(178, 88, 'Capítulo 1 — Chave do 408', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(179, 88, 'Capítulo 2 — Hóspede Inesperado', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(180, 89, 'Capítulo 1 — Pacote Perdido', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(181, 89, 'Capítulo 2 — Chuva Binária', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(182, 90, 'Capítulo 1 — Atracação', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(183, 90, 'Capítulo 2 — Órbita 9', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(184, 91, 'Capítulo 1 — Vernissage', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(185, 91, 'Capítulo 2 — Obra Inacabada', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(186, 92, 'Capítulo 1 — Página em Branco', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(187, 92, 'Capítulo 2 — Ideia que Não Vem', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(188, 93, 'Capítulo 1 — Afinando o Violão', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(189, 93, 'Capítulo 2 — Palco Pequeno', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(190, 94, 'Capítulo 1 — Intro da Faixa', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(191, 94, 'Capítulo 2 — Refrão 7', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(192, 95, 'Capítulo 1 — Box de Ferramentas', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(193, 95, 'Capítulo 2 — Volta à Pista', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(194, 96, 'Capítulo 1 — Última Curva', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(195, 96, 'Capítulo 2 — Reta Final', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(196, 97, 'Capítulo 1 — Areia nos Olhos', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(197, 97, 'Capítulo 2 — Caravana em Movimento', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(198, 98, 'Capítulo 1 — Bússola Quebrada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(199, 98, 'Capítulo 2 — Sem Norte', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(200, 99, 'Capítulo 1 — Dedo no Vidro', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(201, 99, 'Capítulo 2 — Nome que Some', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(202, 100, 'Capítulo 1 — Porta Espelhada', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(203, 100, 'Capítulo 2 — Outro Apartamento', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(204, 101, 'Capítulo 1 — Ar-Condicionado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(205, 101, 'Capítulo 2 — Temperatura Sobe', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(206, 102, 'Capítulo 1 — Protocolo Ativado', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(207, 102, 'Capítulo 2 — Gelo na Rede', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(208, 130, 'Capítulo 1 — Trilha no Escuro', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(209, 130, 'Capítulo 2 — Onde a Floresta Fecha', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(210, 131, 'Capítulo 1 — Boca da Caverna', 1, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(211, 131, 'Capítulo 2 — Eco nas Pedras', 2, '[\"/public/img/paginas/pagina_modelo.jpg\",\"/public/img/paginas/pagina_modelo.jpg\"]', 'publicado', 0, '2026-11-23 11:08:38'),
(212, 134, 'anne o começo', 1, '[\"/public/img/paginas/obra_134/pag_001_6b09b4712be5d.jpg\",\"/public/img/paginas/obra_134/pag_002_6b09b4712c189.jpg\",\"/public/img/paginas/obra_134/pag_003_6b09b4712c4f1.jpg\"]', 'rascunho', 0, '2026-11-27 16:48:49'),
(213, 134, 'anne vai para a escola', 2, '[\"/public/img/paginas/obra_134/pag_001_6b09b4d096727.jpg\",\"/public/img/paginas/obra_134/pag_002_6b09b4d096b4b.jpg\",\"/public/img/paginas/obra_134/pag_003_6b09b4d096e58.jpg\"]', 'rascunho', 0, '2026-11-27 16:50:24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentarios`
--

CREATE TABLE `comentarios` (
  `ID_comentarios` int(11) NOT NULL,
  `obra_ID` int(11) DEFAULT NULL,
  `capitulo_ID` int(11) DEFAULT NULL,
  `usuario_ID` int(11) NOT NULL,
  `parent_ID` int(11) DEFAULT NULL,
  `conteudo` text NOT NULL,
  `data_comentario` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `comentarios`
--

INSERT INTO `comentarios` (`ID_comentarios`, `obra_ID`, `capitulo_ID`, `usuario_ID`, `parent_ID`, `conteudo`, `data_comentario`) VALUES
(3, 25, NULL, 1, NULL, 'amei a receita!', '2026-11-24 13:51:47'),
(4, 4, NULL, 56, NULL, 'achei o livro muito assustador, mais ao mesmo tempo gostei da sereia que apareceu no final ,e achei ela super interessante ,a prefeita vira uma sereia e fica com o monstro do rio', '2026-11-24 15:41:16'),
(5, 20, NULL, 57, NULL, 'achei incrivel', '2026-11-27 16:51:44');

-- --------------------------------------------------------

--
-- Estrutura para tabela `conversas`
--

CREATE TABLE `conversas` (
  `ID_conversa` int(11) NOT NULL,
  `usuario1_ID` int(11) NOT NULL,
  `usuario2_ID` int(11) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `conversas`
--

INSERT INTO `conversas` (`ID_conversa`, `usuario1_ID`, `usuario2_ID`, `data_criacao`) VALUES
(3, 1, 48, '2026-11-24 13:53:45'),
(4, 11, 56, '2026-11-24 15:49:36'),
(5, 26, 57, '2026-11-27 16:53:15');

-- --------------------------------------------------------

--
-- Estrutura para tabela `denuncias`
--

CREATE TABLE `denuncias` (
  `ID_denuncia` int(11) NOT NULL,
  `denunciante_ID` int(11) NOT NULL,
  `denunciado_ID` int(11) DEFAULT NULL,
  `obra_ID` int(11) DEFAULT NULL,
  `tipo` enum('usuario','obra','comentario') NOT NULL DEFAULT 'usuario',
  `motivo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `status` enum('pendente','em_analise','resolvida','descartada') NOT NULL DEFAULT 'pendente',
  `data_denuncia` timestamp NOT NULL DEFAULT current_timestamp(),
  `resolvido_por` int(11) DEFAULT NULL,
  `data_resolucao` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `denuncias`
--

INSERT INTO `denuncias` (`ID_denuncia`, `denunciante_ID`, `denunciado_ID`, `obra_ID`, `tipo`, `motivo`, `descricao`, `status`, `data_denuncia`, `resolvido_por`, `data_resolucao`) VALUES
(2, 3, 49, 84, 'obra', 'Conteúdo inadequado', 'está obra trata de assuntos pesados para crianças de 12 anos, solicito que aumente para 16 anos', 'descartada', '2026-11-23 23:35:36', 1, '2026-11-24 13:19:07'),
(3, 57, 26, 20, 'obra', 'Plágio', 'eu já publiquei essa obra antes, seu ladrão.', 'resolvida', '2026-11-27 16:52:29', 1, '2026-11-27 16:57:44');

-- --------------------------------------------------------

--
-- Estrutura para tabela `favoritos`
--

CREATE TABLE `favoritos` (
  `ID_favoritos` int(11) NOT NULL,
  `leitor_ID` int(11) NOT NULL,
  `obras_ID` int(11) NOT NULL,
  `data_adicao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `favoritos`
--

INSERT INTO `favoritos` (`ID_favoritos`, `leitor_ID`, `obras_ID`, `data_adicao`) VALUES
(1, 1, 37, '2026-10-26 17:30:10'),
(8, 1, 25, '2026-11-23 22:51:07'),
(9, 3, 131, '2026-11-23 22:52:41'),
(10, 56, 33, '2026-11-24 15:48:37'),
(11, 56, 4, '2026-11-24 15:48:48'),
(12, 56, 60, '2026-11-24 15:49:08'),
(13, 57, 20, '2026-11-27 16:51:49');

-- --------------------------------------------------------

--
-- Estrutura para tabela `grupos`
--

CREATE TABLE `grupos` (
  `ID_grupo` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `criador_ID` int(11) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `grupos`
--

INSERT INTO `grupos` (`ID_grupo`, `nome`, `descricao`, `foto_url`, `criador_ID`, `data_criacao`) VALUES
(1, 'grupo teste', 'Só mais um copo de café e uma garrafa vai\r\nSó mais um pouco de fé que o homem não cai\r\n\r\nMais uma bala de chá antes dele morrer\r\nA grana era meu pilar e derrubado fora dele, fogo!\r\n\r\nSão mais que chamas brasas vivas!\r\n\r\nValsa só um pouquinho mais, fogo!\r\nQue consome até a alma do covarde\r\nQue morde e não late, que bate o ponto e foge tarde\r\n\r\nMonte que coberto de escamas eu sou seu Ogum\r\nPorque meu ímpeto é não desistir\r\nMares que desbravam capitães eu sou seu marinheiro bom!\r\n\r\nRajin me jogue os seus vendavais!\r\n\r\nMinha lágrima!\r\nQue rasga a tempestade de dentro pra fora!\r\nMinha lástima, que ignorada por Zeus e Deus\r\nE os seus jesuítas\r\nComo Jeremias hoje eu vou chorar pelo meu, povo\r\n(Me queimem num touro de ouro)\r\nMe queimem num touro de ouro!\r\n\r\nSou o coração e a alma pena na balança\r\nA vela da juventude que com o tempo apaga\r\nMeus pés de cera andam descalços meio fogo e brasa\r\nA pele ferve sinto dor e o ar acaba\r\n\r\nSou carvalho sou a cruz sou o rei e a dama\r\nFeito as pressas por Jesus sua dessemelhança\r\nChamavam de louco, olha o mundo, e dele sinto raiva\r\nSou mandinga sou a bíblia o carnaval e a carta\r\n\r\nSou mandinga sou a bíblia o carnaval e a carta\r\nSou mandinga sou a bíblia o carnaval e minha\r\n\r\nLágrima!\r\nQue rasga a tempestade de dentro pra fora\r\nMinha lástima que ignorada por Zeus e Deus\r\nE os seus jesuítas\r\nComo Jeremias hoje eu vou chorar pelo meu, povo\r\n(Me queimem num touro de ouro)\r\nMe queimem num touro de ouro!', '/public/img/grupos/grupo_6afb100161d3a.jpg', 1, '2026-11-16 14:15:29'),
(2, 'grupo teste', '\"Looping the Rooms\"', '/public/img/grupos/grupo_6afb1169bb37c.jpg', 1, '2026-11-16 14:21:29'),
(3, 'gjhrtjnth', ',ujethg', '/public/img/grupos/grupo_6b05973786317.jpg', 1, '2026-11-24 13:55:03'),
(4, 'grupo robo', 'easdfvdfljkgdfu', '/public/img/grupos/grupo_6b09b5ebc5c73.jpg', 26, '2026-11-27 16:55:07');

-- --------------------------------------------------------

--
-- Estrutura para tabela `grupo_membros`
--

CREATE TABLE `grupo_membros` (
  `ID_membro` int(11) NOT NULL,
  `grupo_ID` int(11) NOT NULL,
  `usuario_ID` int(11) NOT NULL,
  `papel` enum('admin','membro') DEFAULT 'membro',
  `data_entrada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `grupo_membros`
--

INSERT INTO `grupo_membros` (`ID_membro`, `grupo_ID`, `usuario_ID`, `papel`, `data_entrada`) VALUES
(1, 1, 1, 'admin', '2026-11-16 14:15:29'),
(2, 2, 1, 'admin', '2026-11-16 14:21:29'),
(3, 2, 3, 'membro', '2026-11-16 14:32:42'),
(4, 2, 4, 'membro', '2026-11-16 14:32:55'),
(5, 3, 1, 'admin', '2026-11-24 13:55:03'),
(7, 4, 26, 'admin', '2026-11-27 16:55:07'),
(8, 4, 3, 'admin', '2026-11-27 16:55:24'),
(9, 4, 57, 'membro', '2026-11-27 16:55:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `grupo_mensagens`
--

CREATE TABLE `grupo_mensagens` (
  `ID_mensagem` int(11) NOT NULL,
  `grupo_ID` int(11) NOT NULL,
  `remetente_ID` int(11) NOT NULL,
  `conteudo` text NOT NULL,
  `obra_ID` int(11) DEFAULT NULL,
  `data_envio` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `grupo_mensagens`
--

INSERT INTO `grupo_mensagens` (`ID_mensagem`, `grupo_ID`, `remetente_ID`, `conteudo`, `obra_ID`, `data_envio`) VALUES
(1, 2, 1, 'gay', NULL, '2026-11-16 14:35:27'),
(2, 4, 26, 'olá a todos', NULL, '2026-11-27 16:55:45');

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens`
--

CREATE TABLE `mensagens` (
  `ID_mensagem` int(11) NOT NULL,
  `conversa_ID` int(11) NOT NULL,
  `remetente_ID` int(11) NOT NULL,
  `conteudo` text NOT NULL,
  `obra_ID` int(11) DEFAULT NULL,
  `data_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `lida` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mensagens`
--

INSERT INTO `mensagens` (`ID_mensagem`, `conversa_ID`, `remetente_ID`, `conteudo`, `obra_ID`, `data_envio`, `lida`) VALUES
(8, 3, 1, 'eu quero uma caneta', NULL, '2026-11-24 13:54:01', 0),
(9, 4, 56, 'oi', NULL, '2026-11-24 15:49:58', 1),
(10, 4, 56, 'boa tarde', NULL, '2026-11-24 15:50:16', 1),
(11, 4, 56, 'sou a sakura', NULL, '2026-11-24 15:50:33', 1),
(12, 4, 56, 'gostei muito do seu livro', NULL, '2026-11-24 15:50:51', 1),
(13, 4, 11, 'oi', NULL, '2026-11-24 15:51:43', 0),
(14, 4, 11, 'boa tarde', NULL, '2026-11-24 15:51:59', 0),
(15, 5, 57, 'achei sua obra otima', NULL, '2026-11-27 16:53:26', 1),
(16, 5, 26, 'obrigado', NULL, '2026-11-27 16:54:29', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `ID_notificacao` int(11) NOT NULL,
  `usuario_ID` int(11) NOT NULL,
  `de_usuario_ID` int(11) NOT NULL,
  `tipo` enum('comentario','favorito','resposta','seguidor','moderacao') NOT NULL,
  `obra_ID` int(11) DEFAULT NULL,
  `mensagem` text DEFAULT NULL,
  `lida` tinyint(1) NOT NULL DEFAULT 0,
  `data_notificacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `notificacoes`
--

INSERT INTO `notificacoes` (`ID_notificacao`, `usuario_ID`, `de_usuario_ID`, `tipo`, `obra_ID`, `mensagem`, `lida`, `data_notificacao`) VALUES
(1, 43, 1, 'favorito', 37, NULL, 1, '2026-10-26 17:30:10'),
(2, 10, 27, 'favorito', 14, NULL, 0, '2026-11-13 17:25:10'),
(9, 39, 1, 'favorito', 25, NULL, 0, '2026-11-23 22:51:05'),
(10, 39, 1, 'favorito', 25, NULL, 0, '2026-11-23 22:51:07'),
(11, 1, 3, 'favorito', 131, NULL, 1, '2026-11-23 22:52:41'),
(12, 39, 1, 'comentario', 25, NULL, 0, '2026-11-24 13:51:47'),
(13, 48, 1, 'seguidor', NULL, NULL, 0, '2026-11-24 13:53:41'),
(14, 33, 56, 'comentario', 4, NULL, 1, '2026-11-24 15:41:16'),
(15, 34, 56, 'favorito', 33, NULL, 0, '2026-11-24 15:48:37'),
(16, 33, 56, 'favorito', 4, NULL, 0, '2026-11-24 15:48:48'),
(17, 11, 56, 'favorito', 60, NULL, 1, '2026-11-24 15:49:08'),
(18, 11, 56, 'seguidor', NULL, NULL, 1, '2026-11-24 15:49:32'),
(19, 26, 57, 'comentario', 20, NULL, 1, '2026-11-27 16:51:45'),
(20, 26, 57, 'favorito', 20, NULL, 1, '2026-11-27 16:51:49'),
(21, 26, 57, 'seguidor', NULL, NULL, 1, '2026-11-27 16:53:12');

-- --------------------------------------------------------

--
-- Estrutura para tabela `obra_visualizacoes`
--

CREATE TABLE `obra_visualizacoes` (
  `ID_view` int(11) NOT NULL,
  `obra_ID` int(11) NOT NULL,
  `usuario_ID` int(11) DEFAULT NULL,
  `data_view` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `obra_visualizacoes`
--

INSERT INTO `obra_visualizacoes` (`ID_view`, `obra_ID`, `usuario_ID`, `data_view`) VALUES
(1, 1, NULL, '2026-10-23 18:01:23'),
(2, 4, 1, '2026-10-26 14:00:36'),
(3, 5, 1, '2026-10-26 14:00:45'),
(4, 7, 1, '2026-10-26 14:00:49'),
(5, 6, 1, '2026-10-26 14:03:45'),
(7, 75, 1, '2026-10-26 14:38:16'),
(8, 25, 1, '2026-10-26 14:38:19'),
(9, 23, 1, '2026-10-26 14:38:24'),
(10, 66, 1, '2026-10-26 14:43:15'),
(11, 63, 1, '2026-10-26 16:16:40'),
(12, 74, 1, '2026-10-26 16:52:56'),
(13, 82, 1, '2026-10-26 16:53:14'),
(14, 37, 1, '2026-10-26 17:30:04'),
(15, 82, 1, '2026-11-09 13:23:47'),
(16, 40, 9, '2026-11-09 17:41:09'),
(17, 74, 1, '2026-11-13 14:15:43'),
(18, 82, 1, '2026-11-13 15:48:51'),
(19, 14, 27, '2026-11-13 17:25:06'),
(20, 131, 27, '2026-11-13 17:25:19'),
(21, 66, 30, '2026-11-13 17:35:46'),
(22, 22, 31, '2026-11-13 17:38:24'),
(23, 80, 32, '2026-11-13 17:43:12'),
(24, 30, NULL, '2026-11-13 17:50:18'),
(25, 40, NULL, '2026-11-13 17:50:46'),
(27, 30, NULL, '2026-11-13 18:06:14'),
(28, 82, 43, '2026-11-13 19:02:46'),
(29, 37, 1, '2026-11-13 19:30:17'),
(30, 95, 1, '2026-11-13 19:30:49'),
(31, 70, 1, '2026-11-13 19:30:56'),
(32, 32, 1, '2026-11-13 19:31:07'),
(33, 70, 1, '2026-11-16 13:41:02'),
(34, 37, 1, '2026-11-16 13:41:15'),
(35, 71, 1, '2026-11-16 13:45:01'),
(36, 82, 1, '2026-11-16 13:45:12'),
(37, 25, 1, '2026-11-16 13:49:45'),
(38, 9, 1, '2026-11-16 13:49:59'),
(39, 37, 1, '2026-11-23 10:58:01'),
(40, 82, 1, '2026-11-23 11:51:29'),
(41, 74, 1, '2026-11-23 11:51:34'),
(42, 16, 1, '2026-11-23 11:51:46'),
(43, 38, 1, '2026-11-23 16:47:06'),
(44, 48, 1, '2026-11-23 16:55:18'),
(45, 69, 1, '2026-11-23 16:56:12'),
(46, 72, 1, '2026-11-23 16:56:56'),
(47, 81, 1, '2026-11-23 17:11:02'),
(48, 25, 1, '2026-11-23 22:38:21'),
(49, 131, 3, '2026-11-23 22:52:40'),
(50, 84, 3, '2026-11-23 23:33:42'),
(51, 25, 1, '2026-11-24 13:51:21'),
(52, 95, 1, '2026-11-24 13:53:29'),
(53, 60, 56, '2026-11-24 15:35:40'),
(54, 82, 56, '2026-11-24 15:36:22'),
(55, 29, 56, '2026-11-24 15:36:26'),
(56, 33, 56, '2026-11-24 15:36:31'),
(57, 84, 56, '2026-11-24 15:36:42'),
(58, 4, 56, '2026-11-24 15:36:56'),
(59, 25, 3, '2026-11-27 13:14:18'),
(60, 20, 57, '2026-11-27 16:51:14');

-- --------------------------------------------------------

--
-- Estrutura para tabela `seguidores`
--

CREATE TABLE `seguidores` (
  `ID_seguidor` int(11) NOT NULL,
  `seguidor_ID` int(11) NOT NULL,
  `seguido_ID` int(11) NOT NULL,
  `data_seguiu` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `seguidores`
--

INSERT INTO `seguidores` (`ID_seguidor`, `seguidor_ID`, `seguido_ID`, `data_seguiu`) VALUES
(1, 1, 48, '2026-11-24 13:53:41'),
(2, 56, 11, '2026-11-24 15:49:32'),
(3, 57, 26, '2026-11-27 16:53:12');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tags`
--

CREATE TABLE `tags` (
  `ID_tags` int(11) NOT NULL,
  `nomes` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tags`
--

INSERT INTO `tags` (`ID_tags`, `nomes`) VALUES
(8, '+18'),
(9, 'ação'),
(29, 'amizade'),
(3, 'amor'),
(10, 'aventura'),
(34, 'colorido'),
(13, 'comédia'),
(28, 'comédia romântica'),
(30, 'coming of age'),
(22, 'cyberpunk'),
(4, 'darkromance'),
(12, 'drama'),
(18, 'escolar'),
(19, 'esportes'),
(1, 'fantasia'),
(14, 'ficção científica'),
(20, 'histórico'),
(7, 'horror'),
(37, 'infantojuvenil'),
(25, 'isekai'),
(31, 'lgbtqia+'),
(6, 'love'),
(36, 'maduro'),
(23, 'magia'),
(33, 'manhwa'),
(16, 'mistério'),
(2, 'n nhhh'),
(27, 'psicológico'),
(11, 'romance'),
(35, 'serial'),
(5, 'sex'),
(17, 'slice of life'),
(21, 'sobrenatural'),
(24, 'super-heróis'),
(15, 'terror'),
(26, 'thriller'),
(32, 'webtoon');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `ID_usuarios` int(11) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `data_nascimento` date NOT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `redes_sociais` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`redes_sociais`)),
  `tipo` enum('masculino','feminino','outro','nao_informar') DEFAULT 'nao_informar',
  `perfil` enum('admin','comum') DEFAULT 'comum',
  `data_cadastro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`ID_usuarios`, `nickname`, `nome`, `email`, `senha_hash`, `data_nascimento`, `avatar_url`, `bio`, `redes_sociais`, `tipo`, `perfil`, `data_cadastro`) VALUES
(1, 'Um espelho', 'Miguel Silva Berti', 'miguelsberti12@gmail.com', '$2y$10$HNu1K6.Ofq/nmv7Ugq95E.H4yLhghlH.SXXWhYFtWRiIox8DDPIha', '2008-12-04', '/public/img/avatares/avatar_6af72dd678c39.png', '', NULL, 'masculino', 'admin', '2026-10-23 17:59:06'),
(3, 'LuaVermelha', 'Camila Rocha', 'camila.rocha@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1998-03-14', '/public/img/avatares/avatar_6af2023d9f4e7.jpg', 'Desenho histórias de terror suave e romance gótico.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(4, 'TintaAzul', 'Bruno Mendes', 'bruno.mendes@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2001-07-22', '/public/img/avatares/avatar_6af202cf4a513.jpg', 'Webcomics de ficção científica e distopia urbana.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(5, 'PimentaDoce', 'Larissa Nunes', 'larissa.nunes@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1999-11-05', '/public/img/avatares/avatar_6af203534bf45.jpg', 'Comédia romântica e slice of life.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(6, 'CorvoNoturno', 'Diego Alves', 'diego.alves@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1995-01-30', '/public/img/avatares/avatar_6af203cf6fb0a.jpg', 'Mistério, investigação e noirs.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(7, 'EstrelaFofa', 'Beatriz Lima', 'beatriz.lima@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2004-09-18', '/public/img/avatares/avatar_6af2043640d75.jpg', 'Histórias infantis e aventuras leves.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(8, 'PixelSamurai', 'Rafael Okada', 'rafael.okada@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1997-06-12', '/public/img/avatares/avatar_6af204f95bbf6.png', 'Ação, artes marciais e cyberpunk oriental.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(9, 'FlorDeAco', 'Helena Costa', 'helena.costa@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1994-12-01', '/public/img/avatares/avatar_6af2056d1cb14.jpg', 'Fantasia sombria e reinos em guerra.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(10, 'CafeComTinta', 'Pedro Henrique', 'pedro.henrique@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2000-04-27', '/public/img/avatares/avatar_6af731cfda035.jpg', 'Drama cotidiano e relacionamentos.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(11, 'NuvemRosa', 'Sofia Martins', 'sofia.martins@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2003-08-09', '/public/img/avatares/avatar_6af7329368339.jpg', 'Yuri, amizade e crescimento.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(12, 'GatoCosmico', 'André Souza', 'andre.souza@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1996-02-15', '/public/img/avatares/avatar_6af73325c1e0e.jpg', 'Humor absurdo e ficção bizarra.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(13, 'SombraClara', 'Juliana Freitas', 'juliana.freitas@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1998-10-21', '/public/img/avatares/avatar_6af733f676457.webp', 'Suspense psicológico.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(14, 'VentoLeste', 'Marcos Vieira', 'marcos.vieira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2002-05-03', '/public/img/avatares/avatar_6af734b98b80b.jpeg', 'Aventura épica e mapas inventados.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(15, 'MelanciaGeek', 'Paula Ribeiro', 'paula.ribeiro@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2001-12-19', '/public/img/avatares/avatar_6af7357ac3e95.jpg', 'Paródias de jogos e cultura pop.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(16, 'LinhaDura', 'Felipe Cardoso', 'felipe.cardoso@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1993-07-08', '/public/img/avatares/avatar_6af736fbd501d.webp', 'Histórias maduras e realistas.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(17, 'BorboletaInk', 'Amanda Torres', 'amanda.torres@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2005-03-25', '/public/img/avatares/avatar_6af7380b2156a.jpeg', 'Magia escolar e coming of age.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(18, 'RelogioQuebrado', 'Igor Batista', 'igor.batista@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1999-09-11', '/public/img/avatares/avatar_6af738b1199c8.webp', 'Viagem no tempo e paradoxos.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(19, 'ChuvaDePrata', 'Marina Duarte', 'marina.duarte@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1997-01-17', '/public/img/avatares/avatar_6af7394f2b439.jpg', 'Romance e fantasia urbana.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(20, 'BarulhoBaixo', 'Lucas Ferreira', 'lucas.ferreira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2000-11-28', '/public/img/avatares/avatar_6af73a04c63ff.webp', 'Música, bandas e drama adolescente.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(21, 'OlhoDeVidro', 'Renata Pires', 'renata.pires@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1996-06-04', '/public/img/avatares/avatar_6af73adebedd0.png', 'Horror cosmológico e body horror leve.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(22, 'TrilhaSonora', 'Gabriel Monteiro', 'gabriel.monteiro@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2003-02-20', '/public/img/avatares/avatar_6af73bb1c9c77.jpg', 'Histórias inspiradas em playlists.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(23, 'PapelQueimado', 'Isabela Ramos', 'isabela.ramos@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1998-08-13', '/public/img/avatares/avatar_6af73c6349535.jpg', 'Mistério em bibliotecas e cartas antigas.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(24, 'SolDeInverno', 'Thiago Barbosa', 'thiago.barbosa@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1995-04-02', '/public/img/avatares/avatar_6af73d329fb36.webp', 'Drama familiar e reconciliação.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(25, 'MentaFresca', 'Carolina Dias', 'carolina.dias@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2004-10-07', '/public/img/avatares/avatar_6af73de2c1901.jpg', 'Esportes, amizade e superação.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(26, 'CodigoMorto', 'Vinicius Rocha', 'vinicius.rocha@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1997-12-30', '/public/img/avatares/avatar_6af73ed871c0c.jpg', 'Hackers, sistemas e conspiração digital.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(27, 'AsaDePapel', 'Fernanda Melo', 'fernanda.melo@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2001-05-16', '/public/img/avatares/avatar_6af7473fe916a.jpg', 'Fantasia aérea e ilhas flutuantes.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(28, 'RuidoBranco', 'Eduardo Nascimento', 'eduardo.nasc@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1994-09-23', '/public/img/avatares/avatar_6af7483715bb6.jpg', 'Thriller de escritório e segredos.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(29, 'PessegoAzedo', 'Lívia Campos', 'livia.campos@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2002-07-14', '/public/img/avatares/avatar_6af7490de112e.jpg', 'Comédia ácida e anti-heróis.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(30, 'FarolAntigo', 'Rodrigo Teixeira', 'rodrigo.teixeira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1996-03-08', '/public/img/avatares/avatar_6af74a22e85d6.jpg', 'Contos de mar e lendas costeiras.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(31, 'NeonQuiet', 'Yasmin Oliveira', 'yasmin.oliveira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2000-01-26', '/public/img/avatares/avatar_6af74ab6ddb0c.jpg', 'City pop visual e noites na metrópole.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(32, 'PontoFinal', 'Henrique Silva', 'henrique.silva@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1999-06-19', '/public/img/avatares/avatar_6af74bb203c7f.jpg', 'Ficção policial em cidades pequenas.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(33, 'AguaDoce', 'Priscila Andrade', 'priscila.andrade@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2003-11-02', '/public/img/avatares/avatar_6af74c8e697d3.png', 'Vida no interior e magia sutil.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(34, 'FioDental', 'Mateus Gomes', 'mateus.gomes@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1998-04-11', '/public/img/avatares/avatar_6af7536a2a9b4.jpg', 'Humor seco e situações ridículas.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(35, 'CristalQuebrado', 'Nicole Azevedo', 'nicole.azevedo@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1997-08-29', '/public/img/avatares/avatar_6af7540f0544a.jpg', 'Reencarnação e laços do passado.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(36, 'MapaRasgado', 'Otávio Braga', 'otavio.braga@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2001-02-06', '/public/img/avatares/avatar_6af754cc16266.jpg', 'Expedições e artefatos perdidos.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(37, 'SapoAstral', 'Tatiane Lopes', 'tatiane.lopes@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2004-12-15', '/public/img/avatares/avatar_6af75566b03ee.jpg', 'Fantasia engraçada com criaturas estranhas.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(38, 'CinzaQuente', 'Alexandre Pinto', 'alexandre.pinto@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1995-10-31', '/public/img/avatares/avatar_6af75b5b332d6.jpg', 'Pós-apocalipse íntimo.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(39, 'DoceAmargo', 'Gabriela Santos', 'gabriela.santos@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1999-03-21', '/public/img/avatares/avatar_6af75bd922541.jpg', 'Romance com reviravoltas amargas.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(40, 'EchoPark', 'Caio Rezende', 'caio.rezende@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2000-09-09', '/public/img/avatares/avatar_6af75c5338e2c.jpg', 'Skate, rua e amizade.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(41, 'LuaDeMel', 'Patrícia Moreira', 'patricia.moreira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1996-05-27', '/public/img/avatares/avatar_6af75cee41ce8.jpg', 'Romance contemporâneo adulto.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(42, 'BitAmargo', 'Daniel Carvalho', 'daniel.carvalho@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1998-11-14', '/public/img/avatares/avatar_6af75d8d78ee6.webp', 'Indie games e desilusão criativa.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(43, 'FlorSeca', 'Vanessa Rocha', 'vanessa.rocha@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2002-01-08', '/public/img/avatares/avatar_6af75e73d93db.jpg', 'Western mágico no sertão.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(44, 'OndaCurta', 'Ricardo Fonseca', 'ricardo.fonseca@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1997-07-03', '/public/img/avatares/avatar_6af75f12e1197.jpg', 'Rádio pirata e vozes do passado.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(45, 'VidroFosco', 'Elisa Prado', 'elisa.prado@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2001-10-25', '/public/img/avatares/avatar_6af75feacaccd.jpg', 'Identidade, espelhos e dopplegangers.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(46, 'PaoDeQueijo', 'Gustavo Leite', 'gustavo.leite@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2003-06-18', '/public/img/avatares/avatar_6af76094a44a3.jpg', 'Comédia mineira e cotidiano absurdo.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(47, 'NoiteClara', 'Aline Barbosa', 'aline.barbosa@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1994-02-12', '/public/img/avatares/avatar_6af761166b428.jpg', 'Insomnia, cidades dormindo e encontros.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(48, 'TurboCaneta', 'Fábio Araújo', 'fabio.araujo@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2000-08-04', '/public/img/avatares/avatar_6af761a50c94f.jpg', 'Corridas, mecânica e rivalidade.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(49, 'SereiaSemMar', 'Cláudia Nogueira', 'claudia.nogueira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1999-12-22', '/public/img/avatares/avatar_6af76264b5881.jpg', 'Mitologia adaptada ao Brasil urbano.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(50, 'ZeroAbsoluto', 'Leandro Costa', 'leandro.costa@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1996-09-16', '/public/img/avatares/avatar_6af763091c479.jpg', 'Ficção científica fria e ética da IA.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(51, 'MelDeAbacaxi', 'Jéssica Vieira', 'jessica.vieira@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '2004-04-30', '/public/img/avatares/avatar_6af763b981ce9.webp', 'Escola, crush e confusão de verão.', NULL, 'feminino', 'comum', '2026-10-26 11:38:58'),
(52, 'TintaSeca', 'William Fernandes', 'william.fernandes@exemplo.com', '$2y$10$E38o/D3etkVjywbmdualEu3jJGULFhJspHyeS9JEssUHcr7zjkl7C', '1995-11-10', '/public/img/avatares/avatar_6af764c4cee0f.jpg', 'Arte, bloqueio criativo e recomeços.', NULL, 'masculino', 'comum', '2026-10-26 11:38:58'),
(56, 'sakura', 'Laisy Guimarães de Jesus', 'sakuradejesus@gmail.com', '$2y$10$.AaxRXYNtboLlREXvL3/qOlEAju5d9cDfPzBJYdIZqwZ63g28mmyS', '2014-03-19', '/public/img/avatares/avatar_6b05b14f1693a.jpg', '', NULL, 'feminino', 'comum', '2026-11-24 15:35:27'),
(57, 'Maria', 'Maria lurdes', 'Maria@gmail.com', '$2y$10$Rye.JOL6ASpSmrlfBY2dWujcqs3MJKo0zxvA2GQFB2aBzOKK5FjbC', '2000-10-07', '/public/img/avatares/avatar_6b09b397deb73.jpg', NULL, NULL, 'feminino', 'comum', '2026-11-27 16:45:12');

-- --------------------------------------------------------

--
-- Estrutura para tabela `webcomics`
--

CREATE TABLE `webcomics` (
  `ID_obra` int(11) NOT NULL,
  `criador_ID` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `capa_url` varchar(255) DEFAULT NULL,
  `status` enum('rascunho','publicado','concluido','pausado') DEFAULT 'rascunho',
  `classificacao_indicativa` enum('L','10','12','14','16','18') DEFAULT 'L',
  `vizualicacoes` int(11) NOT NULL DEFAULT 0,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `webcomics`
--

INSERT INTO `webcomics` (`ID_obra`, `criador_ID`, `titulo`, `descricao`, `categoria`, `capa_url`, `status`, `classificacao_indicativa`, `vizualicacoes`, `data_criacao`) VALUES
(1, 1, 'pedro na rua', 'mmnghghh', NULL, '/public/img/capas/capa_6adf64e2d4e9d.jpg', 'publicado', 'L', 1, '2026-10-23 17:59:41'),
(3, 33, 'Festa Junina Eterna', 'A festa nunca termina. Quem tenta sair envelhece de uma vez.', NULL, '/public/img/capas/capa_6af74cafe9e68.jpg', 'publicado', '12', 210, '2026-10-26 11:38:58'),
(4, 33, 'Rio que Sussurra', 'No interior, o rio conta fofocas — e uma delas envolve a prefeita.', NULL, '/public/img/capas/capa_6af74cdd3ac44.jpg', 'publicado', '10', 282, '2026-10-26 11:38:58'),
(5, 27, 'Pena de Cobre', 'Uma mensageira aérea carrega cartas que pesam mais do que deveriam.', NULL, '/public/img/capas/capa_6af74787d27ca.jpg', 'publicado', '12', 186, '2026-10-26 11:38:58'),
(6, 27, 'Ilhas de Vento', 'Pilotos de planadores guardam rotas secretas entre ilhas no céu.', NULL, '/public/img/capas/capa_6af747b8a2e22.jpg', 'publicado', '10', 341, '2026-10-26 11:38:58'),
(7, 20, 'Volume Baixo', 'O baixista ouve frequências que ninguém mais escuta — e seguem pessoas.', NULL, '/public/img/capas/capa_6af73a581a9b6.webp', 'publicado', '14', 161, '2026-10-26 11:38:58'),
(8, 20, 'Ensaio Geral', 'Uma banda de garagem descobre que as músicas predizem desastres locais.', NULL, '/public/img/capas/capa_6af73a8cd29f8.webp', 'publicado', '12', 280, '2026-10-26 11:38:58'),
(9, 42, 'Early Access', 'A vida do protagonista está em acesso antecipado. Bugs incluídos.', NULL, '/public/img/capas/capa_6af75e0382b9d.jpg', 'publicado', '12', 311, '2026-10-26 11:38:58'),
(10, 42, 'Game Over Suave', 'Um estúdio indie lança um jogo que não deixa o jogador desistir — na vida real.', NULL, '/public/img/capas/capa_6af75e2dec9d8.jpg', 'publicado', '14', 285, '2026-10-26 11:38:58'),
(11, 17, 'Caderno de Runas', 'Quem escreve no caderno muda um detalhe do dia seguinte. Pequenos detalhes.', NULL, '/public/img/capas/capa_6af7382777dbc.webp', 'publicado', '12', 260, '2026-10-26 11:38:58'),
(12, 17, 'Academia de Ecos', 'Na escola de magia, os feitiços voltam como memórias de vidas passadas.', NULL, '/public/img/capas/capa_6af73847b531f.jpg', 'publicado', '10', 400, '2026-10-26 11:38:58'),
(13, 10, 'Cartas que Não Enviei', 'Ela escreve cartas que nunca posta. Até o dia em que uma some da gaveta.', NULL, '/public/img/capas/capa_6af732573b8b8.jpg', 'publicado', '14', 165, '2026-10-26 11:38:58'),
(14, 10, 'Segundas-feiras', 'Cinco colegas de trabalho compartilham o mesmo elevador e, aos poucos, as mesmas feridas.', NULL, '/public/img/capas/capa_6af732293eda1.jpg', 'publicado', '12', 201, '2026-10-26 11:38:58'),
(15, 19, 'Feiticeira do App', 'Ela vende amuletos por delivery. O cliente 47 pede algo que não deveria existir.', NULL, '/public/img/capas/capa_6af7399338d91.webp', 'publicado', '14', 245, '2026-10-26 11:38:58'),
(16, 19, 'Telhados de Prata', 'Gatos, antenas e um amor que só se encontra quando chove na metrópole.', NULL, '/public/img/capas/capa_6af739b22ec40.webp', 'publicado', '12', 331, '2026-10-26 11:38:58'),
(17, 38, 'Horta no Asfalto', 'Sobreviventes plantam no concreto. As raízes encontram algo antigo.', NULL, '/public/img/capas/capa_6af75b7a9f8ec.jpg', 'publicado', '14', 160, '2026-10-26 11:38:58'),
(18, 38, 'Último Ônibus', 'Depois do fim, ainda passa um ônibus às 3h. O destino é negociável.', NULL, '/public/img/capas/capa_6af75ba2bb9dd.jpg', 'publicado', '16', 200, '2026-10-26 11:38:58'),
(19, 26, 'Servidor Fantasma', 'Dados deletados voltam como mensagens de usuários mortos há décadas.', NULL, '/public/img/capas/capa_6af73f3c138d3.jpg', 'publicado', '16', 220, '2026-10-26 11:38:58'),
(20, 26, 'Rootkit do Coração', 'Um hacker ético encontra um vírus que só infecta quem está apaixonado.', NULL, '/public/img/capas/capa_6af73f6eaa26d.jpg', 'publicado', '14', 301, '2026-10-26 11:38:58'),
(21, 6, 'A Última Ligação', 'Mensagens de voz chegam de um número desligado há anos. Cada áudio revela um pedaço do crime.', NULL, '/public/img/capas/capa_6af203f36aacf.jpg', 'publicado', '16', 155, '2026-10-26 11:38:58'),
(22, 6, 'Dossiê 13', 'Um detetive de casos arquivados reabre um assassinato que a polícia marcou como acidente.', NULL, '/public/img/capas/capa_6af2040f5f731.jpg', 'publicado', '16', 191, '2026-10-26 11:38:58'),
(23, 35, 'Laço de Fio Vermelho', 'Duas almas ligadas por um fio — e alguém está cortando com a tesoura errada.', NULL, '/public/img/capas/capa_6af7542e14e56.webp', 'publicado', '12', 301, '2026-10-26 11:38:58'),
(24, 35, 'Segundo Nome', 'Ela acorda com um nome novo tatuado na pele a cada ciclo lunar.', NULL, '/public/img/capas/capa_6af75488969c2.jpg', 'publicado', '14', 265, '2026-10-26 11:38:58'),
(25, 39, 'A confeiteira', 'Uma confeiteira serve doces que fazem as pessoas confessarem segredos.', NULL, '/public/img/capas/capa_6af75c05721f4.jpg', 'publicado', '12', 280, '2026-10-26 11:38:58'),
(26, 39, 'Quase Casamento', 'Três semanas antes do sim, ela descobre o segundo Instagram dele.', NULL, '/public/img/capas/capa_6af75c2708a44.jpg', 'publicado', '14', 410, '2026-10-26 11:38:58'),
(27, 40, 'Shape do Verão', 'O treino é físico. O adversário é o próprio reflexo de dez anos atrás.', NULL, '/public/img/capas/capa_6af75c8be75c1.jpg', 'publicado', '12', 190, '2026-10-26 11:38:58'),
(28, 40, 'Meia-noite no Parque', 'Skatistas, luzes quebradas e uma corrida que atravessa sonhos.', NULL, '/public/img/capas/capa_6af75cb9a5dcf.jpg', 'publicado', '10', 330, '2026-10-26 11:38:58'),
(29, 7, 'Ilha dos Botões', 'Numa ilha feita de botões coloridos, cada cor abre um portal para um tipo de aventura.', NULL, '/public/img/capas/capa_6af20475bb9a7.jpg', 'publicado', 'L', 411, '2026-10-26 11:38:58'),
(30, 7, 'Dragões de Bolso 2', 'Uma menina encontra um dragão do tamanho de um gato e precisa escondê-lo da escola.', NULL, '/public/img/capas/capa_6af2049d2420a.jpg', 'publicado', 'L', 682, '2026-10-26 11:38:58'),
(31, 30, 'Conchas Vazias', 'Pescadores encontram conchas com vozes de náufragos ainda vivos.', NULL, '/public/img/capas/capa_6af74a46ef688.jpg', 'publicado', '14', 170, '2026-10-26 11:38:58'),
(32, 30, 'Luz de Névoa', 'O farol acende sozinho quando alguém vai morrer no mar.', NULL, '/public/img/capas/capa_6af74a6a2daa0.jpg', 'publicado', '12', 241, '2026-10-26 11:38:58'),
(33, 34, 'Reunião de Condomínio', 'Fantasmas também pagam taxa extra. A assembleia é tensa.', NULL, '/public/img/capas/capa_6af753a2a0439.webp', 'publicado', '12', 351, '2026-10-26 11:38:58'),
(34, 34, 'Problema de Primeiro Mundo', 'Um influencer perde o carregador e desencadeia o colapso social.', NULL, '/public/img/capas/capa_6af753d782066.jpg', 'publicado', '10', 480, '2026-10-26 11:38:58'),
(35, 9, 'Jardim das Lanças', 'Uma guarda real jura proteger a princesa — mesmo quando a ordem é eliminá-la.', NULL, '/public/img/capas/capa_6af2059c5dab6.jpg', 'publicado', '14', 240, '2026-10-26 11:38:58'),
(36, 9, 'Coroa de Cinzas', 'Três reinos disputam o trono após a morte da rainha de ferro. Traição é a moeda mais valiosa.', NULL, '/public/img/capas/capa_6af205b003d2d.jpg', 'publicado', '16', 320, '2026-10-26 11:38:58'),
(37, 43, 'Cemitério de Cactos', 'Quem enterra segredos no cemitério de cactos vê flores nascerem com rostos.', NULL, '/public/img/capas/capa_6af75eb0ed273.jpg', 'publicado', '16', 179, '2026-10-26 11:38:58'),
(38, 43, 'Poente de Pó', 'No sertão mágico, pistoleiros negociam com entidades da seca.', NULL, '/public/img/capas/capa_6af75ed0ad3a2.jpg', 'publicado', '14', 251, '2026-10-26 11:38:58'),
(39, 12, 'Pão com Geleia Dimensional', 'Cada fatia abre um universo. O problema é o café da manhã de segunda.', NULL, '/public/img/capas/capa_6af733463f224.jpg', 'publicado', 'L', 430, '2026-10-26 11:38:58'),
(40, 12, 'Meu Chefe é um Alien', 'O expediente normal... até o chefe tirar o disfarce na festa da firma.', NULL, '/public/img/capas/capa_6af733a903415.jpg', 'publicado', '10', 512, '2026-10-26 11:38:58'),
(41, 16, 'Contrato Verbal', 'Promessas feitas no bar valem mais do que papel assinado — e cobram mais caro.', NULL, '/public/img/capas/capa_6af7372c02cd2.jpg', 'publicado', '18', 140, '2026-10-26 11:38:58'),
(42, 16, 'Horas Extras', 'Um segurança de hospital vê o que acontece depois que os médicos vão embora.', NULL, '/public/img/capas/capa_6af737658a752.jpg', 'publicado', '16', 180, '2026-10-26 11:38:58'),
(43, 41, 'Lista de Casamento', 'Cada presente da lista acorda uma memória que os dois preferiam esquecer.', NULL, '/public/img/capas/capa_6af75d0d976cc.jpg', 'publicado', '14', 240, '2026-10-26 11:38:58'),
(44, 41, 'Fim de Semana em Búzios', 'Um casal tenta salvar o relacionamento em três dias — com testemunhas indesejadas.', NULL, '/public/img/capas/capa_6af75d2e80760.jpg', 'publicado', '16', 360, '2026-10-26 11:38:58'),
(45, 3, 'Noites de Carmim', 'Romance gótico entre uma arquivista e um estranho que só aparece quando a lua está vermelha.', NULL, '/public/img/capas/capa_6af202652e712.jpg', 'publicado', '16', 89, '2026-10-26 11:38:58'),
(46, 3, 'O Casarão das Cortinas', 'Uma herdeira volta à mansão da família e descobre que as cortinas sussurram segredos dos mortos.', NULL, '/public/img/capas/capa_6af2028113177.jpg', 'publicado', '14', 120, '2026-10-26 11:38:58'),
(47, 36, 'O Colecionador de Ruínas', 'Ele compra pedaços de civilizações. Uma delas ainda está habitada.', NULL, '/public/img/capas/capa_6af754fcb0cc4.jpg', 'publicado', '14', 180, '2026-10-26 11:38:58'),
(48, 36, 'Expedição Sul', 'Um diário de viagem leva um grupo a um continente que não está nos GPS.', NULL, '/public/img/capas/capa_6af75530abf0c.jpg', 'publicado', '12', 236, '2026-10-26 11:38:58'),
(49, 15, 'Patch 13.37', 'A atualização do MMORPG fundiu o jogo com a cidade. Quem é jogador agora?', NULL, '/public/img/capas/capa_6af735a3b9064.jpg', 'publicado', '12', 340, '2026-10-26 11:38:58'),
(50, 15, 'NPC de Férias', 'Um personagem de jogo ganha consciência e decide tirar férias no mundo real.', NULL, '/public/img/capas/capa_6af735d9e85e7.webp', 'publicado', '10', 560, '2026-10-26 11:38:58'),
(51, 51, 'Prova Surpresa', 'A professora aplica uma prova sobre o futuro dos alunos — com respostas já preenchidas.', NULL, '/public/img/capas/capa_6af7641b3b200.jpg', 'publicado', '12', 300, '2026-10-26 11:38:58'),
(52, 51, 'Verão do Terceiro Ano', 'Férias, festival da cidade e um crush que só fala por figurinhas.', NULL, '/public/img/capas/capa_6af7648fe55a2.jpeg', 'publicado', '10', 470, '2026-10-26 11:38:58'),
(53, 25, 'Time B', 'O banco de reservas de um time de vôlei decide virar protagonista da temporada.', NULL, '/public/img/capas/capa_6af73e17c360a.jpg', 'publicado', 'L', 360, '2026-10-26 11:38:58'),
(54, 25, 'Última Volta', 'Patinação artística, rivalidade e o preço de um ouro olímpico.', NULL, '/public/img/capas/capa_6af73e421fa60.jpg', 'publicado', '10', 420, '2026-10-26 11:38:58'),
(55, 31, 'Vitrine', 'Manequins da avenida principal piscam em código. Uma vendedora traduz.', NULL, '/public/img/capas/capa_6af74ae2daf5a.jpg', 'publicado', '12', 225, '2026-10-26 11:38:58'),
(56, 31, 'Madrugada 3:33', 'A cidade fica silenciosa por um minuto. Quem se mexe desaparece.', NULL, '/public/img/capas/capa_6af74b0991fa9.jpg', 'publicado', '14', 315, '2026-10-26 11:38:58'),
(57, 47, 'Farmácia 24h', 'Às 3h só entram clientes que precisam esquecer algo.', NULL, '/public/img/capas/capa_6af7613be0281.jpg', 'publicado', '16', 195, '2026-10-26 11:38:58'),
(58, 47, 'Insones', 'Um clube de pessoas que não dormem desde a mesma data.', NULL, '/public/img/capas/capa_6af7615c70d44.png', 'publicado', '14', 230, '2026-10-26 11:38:58'),
(59, 11, 'Playlist Secreta', 'Uma mixtape anônima muda a rotina de duas garotas em cidades diferentes.', NULL, '/public/img/capas/capa_6af732e06d6cc.webp', 'publicado', '10', 290, '2026-10-26 11:38:58'),
(60, 11, 'Nós Duas no Terceiro Ano', 'Amizade, ciúmes e o primeiro amor que nenhuma das duas soube nomear a tempo.', NULL, '/public/img/capas/capa_6af732b233b49.jpg', 'publicado', '12', 381, '2026-10-26 11:38:58'),
(61, 21, 'Pele Emprestada', 'Uma doença faz a pele lembrar rostos de estranhos. A cura tem preço.', NULL, '/public/img/capas/capa_6af73b10bdc70.webp', 'publicado', '18', 175, '2026-10-26 11:38:58'),
(62, 21, 'Museu das Coisas Erradas', 'Exposições que não deveriam estar ali. Visitantes que não deveriam sair.', NULL, '/public/img/capas/capa_6af73b3a4cf97.jpg', 'publicado', '16', 230, '2026-10-26 11:38:58'),
(63, 44, 'Locutor Fantasma', 'O novo estagiário lê o teleprompter — e as palavras não são dele.', NULL, '/public/img/capas/capa_6af75f63053c6.jpg', 'publicado', '14', 186, '2026-10-26 11:38:58'),
(64, 44, 'Rádio AM 1300', 'Uma frequência toca só à madrugada: pedidos de ajuda de 1978.', NULL, '/public/img/capas/capa_6af75f9a0496c.webp', 'publicado', '12', 295, '2026-10-26 11:38:58'),
(65, 46, 'Reunião de Família em Contagem', 'Tios, fofoca e um primo que pode ser um lobisomem mineiro.', NULL, '/public/img/capas/capa_6af760b4a70ea.jpg', 'publicado', '10', 340, '2026-10-26 11:38:58'),
(66, 46, 'Fila do Padoca', 'A fila da padaria de BH é um portal. O pão de queijo é o ticket.', NULL, '/public/img/capas/capa_6af760ebad6b8.jpg', 'publicado', 'L', 612, '2026-10-26 11:38:58'),
(67, 23, 'Carta para Ninguém', 'Uma caixa de correio recebe cartas endereçadas a nomes inventados — e alguém responde.', NULL, '/public/img/capas/capa_6af73c9d863ef.webp', 'publicado', '12', 255, '2026-10-26 11:38:58'),
(68, 23, 'Biblioteca do Andar Zero', 'Embaixo da biblioteca pública há um andar que só abre com livros proibidos.', NULL, '/public/img/capas/capa_6af73ceec40fb.webp', 'publicado', '14', 310, '2026-10-26 11:38:58'),
(69, 29, 'Reunião Cancelada', 'Deuses do Olimpo fazem home office. O apocalipse é um e-mail não lido.', NULL, '/public/img/capas/capa_6af7496fbc347.webp', 'publicado', '12', 291, '2026-10-26 11:38:58'),
(70, 29, 'Anti-Heroína', 'Ela tenta ser a vilã da própria vida e falha de forma espetacular.', NULL, '/public/img/capas/capa_6af749d1c86d8.webp', 'publicado', '14', 372, '2026-10-26 11:38:58'),
(71, 5, 'Café da Esquina', 'Toda manhã o mesmo pedido, o mesmo sorriso. Até o dia em que o café queima e a conversa começa.', NULL, '/public/img/capas/capa_6af2036a623c2.jpg', 'publicado', 'L', 521, '2026-10-26 11:38:58'),
(72, 5, 'Erro de Casting', 'Ela foi contratada para ser a vilã da novela da vida dele — e acabou se apaixonando no set.', NULL, '/public/img/capas/capa_6af2038cd36f5.png', 'publicado', '12', 451, '2026-10-26 11:38:58'),
(73, 8, 'Dojo da Chuva Ácida', 'Treinos noturnos sob chuva corrosiva: só quem aguentar a dor merece o título de mestre.', NULL, '/public/img/capas/capa_6af205216e8bc.jpg', 'publicado', '12', 175, '2026-10-26 11:38:58'),
(74, 8, 'Katana zero', 'Em Neo-Kyoto, um ronin digital corta códigos e contratos com uma lâmina de luz.', NULL, '/public/img/capas/capa_6af2053c6c4ee.jpg', 'publicado', '14', 293, '2026-10-26 11:38:58'),
(75, 32, 'Poço Coberto', 'Uma cidade esconde um poço sob a praça. O que sobe de lá não é água.', NULL, '/public/img/capas/capa_6af74c0171b1d.jpg', 'publicado', '16', 196, '2026-10-26 11:38:58'),
(76, 32, 'Delegacia do Interior', 'O único detetive da cidade recebe um caso grande demais para o mapa.', NULL, '/public/img/capas/capa_6af74c266a21a.jpg', 'publicado', '14', 260, '2026-10-26 11:38:58'),
(77, 18, 'Fuso Zero', 'Uma agência corrige paradoxos. O novo estagiário é a falha que eles procuravam.', NULL, '/public/img/capas/capa_6af738c7e3507.jpg', 'publicado', '14', 210, '2026-10-26 11:38:58'),
(78, 18, '17 de Julho, de Novo e de Novo', 'Ele acorda sempre na mesma segunda-feira — até alguém lembrar com ele.', NULL, '/public/img/capas/capa_6af7390f23594.jpg', 'publicado', '12', 350, '2026-10-26 11:38:58'),
(79, 28, 'Meta Anual', 'A meta da empresa é sacrifício. Literalmente.', NULL, '/public/img/capas/capa_6af7487f88d28.jpg', 'publicado', '18', 150, '2026-10-26 11:38:58'),
(80, 28, 'Open Office', 'No escritório aberto, ninguém fala — mas todos escutam pensamentos alheios.', NULL, '/public/img/capas/capa_6af748c94f9ef.jpg', 'publicado', '16', 206, '2026-10-26 11:38:58'),
(81, 37, 'Poção Errada', 'Uma poção de crescimento foi trocada por uma de sinceridade total. Caos.', NULL, '/public/img/capas/capa_6af75596efbf2.jpg', 'publicado', '10', 391, '2026-10-26 11:38:58'),
(82, 37, 'Academia dos Sapos', 'Sapos magos disputam a taça interdimensional. O mascote é humano.', NULL, '/public/img/capas/capa_6af75b0a1fbca.jpg', 'publicado', 'L', 527, '2026-10-26 11:38:58'),
(83, 49, 'Canto no Metrô', 'Quem ouve a melodia no vagão esquece a estação em que ia descer.', NULL, '/public/img/capas/capa_6af7627fcdaa9.jpg', 'publicado', '10', 280, '2026-10-26 11:38:58'),
(84, 49, 'Iemanjá de Concreto', 'Uma sereia vive no rio pinheiros e trabalha em call center.', NULL, '/public/img/capas/capa_6af762c38289b.jpg', 'publicado', '12', 402, '2026-10-26 11:38:58'),
(85, 24, 'Retrato na Parede', 'O quadro da sala muda de expressão quando a família mente.', NULL, '/public/img/capas/capa_6af73d58c6a64.jpg', 'publicado', '14', 190, '2026-10-26 11:38:58'),
(86, 24, 'Almoço de Domingo', 'Três irmãos se reencontram para decidir o destino da casa da mãe.', NULL, '/public/img/capas/capa_6af73d813478c.jpg', 'publicado', '12', 270, '2026-10-26 11:38:58'),
(87, 13, 'Reflexo Atrasado', 'O espelho mostra ações que ela ainda não fez — com cinco minutos de antecedência.', NULL, '/public/img/capas/capa_6af734213f7aa.webp', 'publicado', '14', 195, '2026-10-26 11:38:58'),
(88, 13, 'Quarto 408', 'Hóspedes relatam o mesmo sonho no mesmo quarto. A recepcionista nunca confirma reservas.', NULL, '/public/img/capas/capa_6af7345a8d472.jpg', 'publicado', '16', 270, '2026-10-26 11:38:58'),
(89, 4, 'Chuva de Dados', 'A cidade inteira recebe memórias de outras pessoas como chuva digital. Quem é você de verdade?', NULL, '/public/img/capas/capa_6af202f281cff.jpg', 'publicado', '14', 210, '2026-10-26 11:38:58'),
(90, 4, 'Estação Órbita 9', 'Em uma estação espacial decadente, técnicos descobrem que o sistema de suporte vital tem vontade própria.', NULL, '/public/img/capas/capa_6af20323a6fd1.jpg', 'publicado', '12', 340, '2026-10-26 11:38:58'),
(91, 52, 'Exposição Final', 'Na noite da exposição, os quadros trocam de lugar sozinhos.', NULL, '/public/img/capas/capa_6af764e0309b8.webp', 'publicado', '14', 180, '2026-10-26 11:38:58'),
(92, 52, 'Bloqueio Criativo', 'Um desenhista só consegue desenhar o que ainda vai acontecer.', NULL, '/public/img/capas/capa_6af7650481cd9.jpg', 'publicado', '12', 250, '2026-10-26 11:38:58'),
(93, 22, 'Show Acústico', 'No último show da turnê, o público começa a cantar letras que ainda não foram escritas.', NULL, '/public/img/capas/capa_6af73bd2b32c1.webp', 'publicado', '12', 200, '2026-10-26 11:38:58'),
(94, 22, 'Faixa 7', 'Cada capítulo é uma música. Pule a faixa 7 e o final muda.', NULL, '/public/img/capas/capa_6af73c2890c0d.jpg', 'publicado', '10', 390, '2026-10-26 11:38:58'),
(95, 48, 'Pit Stop', 'No boxe, o mecânico conserta mais do que motores.', NULL, '/public/img/capas/capa_6af761dc11994.jpg', 'publicado', '10', 212, '2026-10-26 11:38:58'),
(96, 48, 'Reta Final', 'Corridas ilegais onde o combustível é tinta de tatuagem mágica.', NULL, '/public/img/capas/capa_6af7621770e8c.jpg', 'publicado', '12', 320, '2026-10-26 11:38:58'),
(97, 14, 'Caravana das Areias', 'Mercadores atravessam um deserto que muda de forma a cada noite.', NULL, '/public/img/capas/capa_6af734dbf0b3e.jpg', 'publicado', '12', 220, '2026-10-26 11:38:58'),
(98, 14, 'Mapa sem Norte', 'Uma cartógrafa desenha terras que ainda não existem. E então elas aparecem.', NULL, '/public/img/capas/capa_6af735023b444.jpg', 'publicado', '10', 310, '2026-10-26 11:38:58'),
(99, 45, 'Nome no Vidro', 'Embaça o espelho e aparece um nome. Sempre o da próxima pessoa que você vai magoar.', NULL, '/public/img/capas/capa_6af7602be2001.jpg', 'publicado', '14', 200, '2026-10-26 11:38:58'),
(100, 45, 'Apartamento Espelho', 'O apartamento em frente é idêntico — inclusive os moradores.', NULL, '/public/img/capas/capa_6af76062ae796.jpg', 'publicado', '16', 270, '2026-10-26 11:38:58'),
(101, 50, 'Temperatura de Sala', 'O termostato do prédio controla humor, memória e lealdade.', NULL, '/public/img/capas/capa_6af7632ae685b.jpg', 'publicado', '14', 175, '2026-10-26 11:38:58'),
(102, 50, 'Protocolo Gelo', 'Uma IA de pesquisa climática decide que humanos são a variável a eliminar.', NULL, '/public/img/capas/capa_6af7637e26205.jpg', 'publicado', '16', 260, '2026-10-26 11:38:58'),
(130, 1, 'floresta no escuro', 'il,kmhyytmhtyjy', NULL, '/public/img/capas/capa_6af72e6579ec0.png', 'publicado', 'L', 0, '2026-10-26 14:06:13'),
(131, 1, 'a carverna', 'caverna', NULL, '/public/img/capas/capa_6af72f6a18082.webp', 'publicado', 'L', 2, '2026-11-13 15:40:26'),
(134, 57, 'Lenda de anne', 'anne vai em direção ao impossivel', NULL, '/public/img/capas/capa_6b09b4359bcc3.webp', 'publicado', 'L', 0, '2026-11-27 16:47:49');

-- --------------------------------------------------------

--
-- Estrutura para tabela `webcomics_tags`
--

CREATE TABLE `webcomics_tags` (
  `obras_ID` int(11) NOT NULL,
  `tag_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `webcomics_tags`
--

INSERT INTO `webcomics_tags` (`obras_ID`, `tag_ID`) VALUES
(1, 1),
(1, 10),
(1, 33),
(3, 10),
(3, 12),
(3, 35),
(4, 13),
(4, 29),
(5, 1),
(5, 10),
(5, 30),
(6, 14),
(6, 28),
(7, 10),
(7, 15),
(7, 31),
(8, 16),
(8, 36),
(9, 10),
(9, 17),
(9, 37),
(10, 18),
(10, 32),
(11, 10),
(11, 19),
(11, 33),
(12, 20),
(12, 34),
(13, 10),
(13, 21),
(13, 35),
(14, 22),
(14, 29),
(15, 10),
(15, 23),
(15, 30),
(16, 24),
(16, 28),
(17, 10),
(17, 25),
(17, 31),
(18, 26),
(18, 36),
(19, 10),
(19, 27),
(19, 37),
(20, 9),
(20, 32),
(21, 10),
(21, 33),
(22, 11),
(22, 34),
(23, 10),
(23, 12),
(23, 35),
(24, 13),
(24, 29),
(25, 1),
(25, 10),
(25, 30),
(26, 14),
(26, 28),
(27, 10),
(27, 15),
(27, 31),
(28, 16),
(28, 36),
(29, 10),
(29, 17),
(29, 37),
(30, 18),
(30, 32),
(31, 10),
(31, 19),
(31, 33),
(32, 20),
(32, 34),
(33, 10),
(33, 21),
(33, 35),
(34, 22),
(34, 29),
(35, 10),
(35, 23),
(35, 30),
(36, 24),
(36, 28),
(37, 10),
(37, 25),
(37, 31),
(38, 26),
(38, 36),
(39, 10),
(39, 27),
(39, 37),
(40, 9),
(40, 32),
(41, 10),
(41, 33),
(42, 11),
(42, 34),
(43, 10),
(43, 12),
(43, 35),
(44, 13),
(44, 29),
(45, 1),
(45, 10),
(45, 30),
(46, 14),
(46, 28),
(47, 10),
(47, 15),
(47, 31),
(48, 16),
(48, 36),
(49, 10),
(49, 17),
(49, 37),
(50, 18),
(50, 32),
(51, 10),
(51, 19),
(51, 33),
(52, 20),
(52, 34),
(53, 10),
(53, 21),
(53, 35),
(54, 22),
(54, 29),
(55, 10),
(55, 23),
(55, 30),
(56, 24),
(56, 28),
(57, 10),
(57, 25),
(57, 31),
(58, 26),
(58, 36),
(59, 10),
(59, 27),
(59, 37),
(60, 9),
(60, 32),
(61, 10),
(61, 33),
(62, 11),
(62, 34),
(63, 10),
(63, 12),
(63, 35),
(64, 13),
(64, 29),
(65, 1),
(65, 10),
(65, 30),
(66, 14),
(66, 28),
(67, 10),
(67, 15),
(67, 31),
(68, 16),
(68, 36),
(69, 10),
(69, 17),
(69, 37),
(70, 18),
(70, 32),
(71, 10),
(71, 19),
(71, 33),
(72, 20),
(72, 34),
(73, 10),
(73, 21),
(73, 35),
(74, 22),
(74, 29),
(75, 10),
(75, 23),
(75, 30),
(76, 24),
(76, 28),
(77, 10),
(77, 25),
(77, 31),
(78, 26),
(78, 36),
(79, 10),
(79, 27),
(79, 37),
(80, 9),
(80, 32),
(81, 10),
(81, 33),
(82, 11),
(82, 34),
(83, 10),
(83, 12),
(83, 35),
(84, 13),
(84, 29),
(85, 1),
(85, 10),
(85, 30),
(86, 14),
(86, 28),
(87, 10),
(87, 15),
(87, 31),
(88, 16),
(88, 36),
(89, 10),
(89, 17),
(89, 37),
(90, 18),
(90, 32),
(91, 10),
(91, 19),
(91, 33),
(92, 20),
(92, 34),
(93, 10),
(93, 21),
(93, 35),
(94, 22),
(94, 29),
(95, 10),
(95, 23),
(95, 30),
(96, 24),
(96, 28),
(97, 10),
(97, 25),
(97, 31),
(98, 26),
(98, 36),
(99, 10),
(99, 27),
(99, 37),
(100, 9),
(100, 32),
(101, 10),
(101, 33),
(102, 11),
(102, 34),
(130, 1),
(130, 18),
(130, 32),
(131, 10),
(131, 19),
(131, 33),
(134, 1),
(134, 10);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `avaliacoes`
--
ALTER TABLE `avaliacoes`
  ADD PRIMARY KEY (`ID_avaliacao`),
  ADD UNIQUE KEY `unico_avaliacao_usuario_obra` (`Usuario_ID`,`Obras_ID`),
  ADD KEY `fk_avaliacoes_obra` (`Obras_ID`);

--
-- Índices de tabela `capitulos`
--
ALTER TABLE `capitulos`
  ADD PRIMARY KEY (`ID_capitulo`),
  ADD UNIQUE KEY `unico_capitulo_ordem` (`obras_ID`,`ordem`);

--
-- Índices de tabela `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`ID_comentarios`),
  ADD KEY `fk_comentarios_obra` (`obra_ID`),
  ADD KEY `fk_comentarios_capitulo` (`capitulo_ID`),
  ADD KEY `fk_comentarios_usuario` (`usuario_ID`);

--
-- Índices de tabela `conversas`
--
ALTER TABLE `conversas`
  ADD PRIMARY KEY (`ID_conversa`),
  ADD UNIQUE KEY `unico_par` (`usuario1_ID`,`usuario2_ID`),
  ADD KEY `fk_conv_u2` (`usuario2_ID`);

--
-- Índices de tabela `denuncias`
--
ALTER TABLE `denuncias`
  ADD PRIMARY KEY (`ID_denuncia`),
  ADD KEY `fk_den_denunciante` (`denunciante_ID`),
  ADD KEY `fk_den_denunciado` (`denunciado_ID`),
  ADD KEY `fk_den_obra` (`obra_ID`);

--
-- Índices de tabela `favoritos`
--
ALTER TABLE `favoritos`
  ADD PRIMARY KEY (`ID_favoritos`),
  ADD UNIQUE KEY `unico_favorito_usuario_obra` (`leitor_ID`,`obras_ID`),
  ADD KEY `fk_favoritos_obra` (`obras_ID`);

--
-- Índices de tabela `grupos`
--
ALTER TABLE `grupos`
  ADD PRIMARY KEY (`ID_grupo`),
  ADD KEY `fk_grupo_criador` (`criador_ID`);

--
-- Índices de tabela `grupo_membros`
--
ALTER TABLE `grupo_membros`
  ADD PRIMARY KEY (`ID_membro`),
  ADD UNIQUE KEY `uq_grupo_user` (`grupo_ID`,`usuario_ID`),
  ADD KEY `fk_gm_user` (`usuario_ID`);

--
-- Índices de tabela `grupo_mensagens`
--
ALTER TABLE `grupo_mensagens`
  ADD PRIMARY KEY (`ID_mensagem`),
  ADD KEY `fk_gmsg_grupo` (`grupo_ID`),
  ADD KEY `fk_gmsg_user` (`remetente_ID`);

--
-- Índices de tabela `mensagens`
--
ALTER TABLE `mensagens`
  ADD PRIMARY KEY (`ID_mensagem`),
  ADD KEY `fk_msg_conv` (`conversa_ID`),
  ADD KEY `fk_msg_rem` (`remetente_ID`),
  ADD KEY `fk_msg_obra` (`obra_ID`);

--
-- Índices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`ID_notificacao`),
  ADD KEY `fk_notif_usuario` (`usuario_ID`),
  ADD KEY `fk_notif_de_usuario` (`de_usuario_ID`),
  ADD KEY `fk_notif_obra` (`obra_ID`);

--
-- Índices de tabela `obra_visualizacoes`
--
ALTER TABLE `obra_visualizacoes`
  ADD PRIMARY KEY (`ID_view`),
  ADD KEY `idx_obra_data` (`obra_ID`,`data_view`),
  ADD KEY `idx_obra_user` (`obra_ID`,`usuario_ID`),
  ADD KEY `fk_view_user` (`usuario_ID`);

--
-- Índices de tabela `seguidores`
--
ALTER TABLE `seguidores`
  ADD PRIMARY KEY (`ID_seguidor`),
  ADD UNIQUE KEY `unico_seguir` (`seguidor_ID`,`seguido_ID`),
  ADD KEY `fk_seg_seguido` (`seguido_ID`);

--
-- Índices de tabela `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`ID_tags`),
  ADD UNIQUE KEY `nomes` (`nomes`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`ID_usuarios`),
  ADD UNIQUE KEY `nickname` (`nickname`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `webcomics`
--
ALTER TABLE `webcomics`
  ADD PRIMARY KEY (`ID_obra`),
  ADD KEY `fk_webcomics_criador` (`criador_ID`);

--
-- Índices de tabela `webcomics_tags`
--
ALTER TABLE `webcomics_tags`
  ADD PRIMARY KEY (`obras_ID`,`tag_ID`),
  ADD KEY `fk_webcomics_tags_tag` (`tag_ID`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `avaliacoes`
--
ALTER TABLE `avaliacoes`
  MODIFY `ID_avaliacao` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `capitulos`
--
ALTER TABLE `capitulos`
  MODIFY `ID_capitulo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=214;

--
-- AUTO_INCREMENT de tabela `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `ID_comentarios` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `conversas`
--
ALTER TABLE `conversas`
  MODIFY `ID_conversa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `denuncias`
--
ALTER TABLE `denuncias`
  MODIFY `ID_denuncia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `favoritos`
--
ALTER TABLE `favoritos`
  MODIFY `ID_favoritos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `grupos`
--
ALTER TABLE `grupos`
  MODIFY `ID_grupo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `grupo_membros`
--
ALTER TABLE `grupo_membros`
  MODIFY `ID_membro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `grupo_mensagens`
--
ALTER TABLE `grupo_mensagens`
  MODIFY `ID_mensagem` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `mensagens`
--
ALTER TABLE `mensagens`
  MODIFY `ID_mensagem` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `ID_notificacao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de tabela `obra_visualizacoes`
--
ALTER TABLE `obra_visualizacoes`
  MODIFY `ID_view` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de tabela `seguidores`
--
ALTER TABLE `seguidores`
  MODIFY `ID_seguidor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `tags`
--
ALTER TABLE `tags`
  MODIFY `ID_tags` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `ID_usuarios` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT de tabela `webcomics`
--
ALTER TABLE `webcomics`
  MODIFY `ID_obra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=135;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `avaliacoes`
--
ALTER TABLE `avaliacoes`
  ADD CONSTRAINT `fk_avaliacoes_obra` FOREIGN KEY (`Obras_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_avaliacoes_usuario` FOREIGN KEY (`Usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `capitulos`
--
ALTER TABLE `capitulos`
  ADD CONSTRAINT `fk_capitulos_obra` FOREIGN KEY (`obras_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `fk_comentarios_capitulo` FOREIGN KEY (`capitulo_ID`) REFERENCES `capitulos` (`ID_capitulo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comentarios_obra` FOREIGN KEY (`obra_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comentarios_usuario` FOREIGN KEY (`usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `conversas`
--
ALTER TABLE `conversas`
  ADD CONSTRAINT `fk_conv_u1` FOREIGN KEY (`usuario1_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_conv_u2` FOREIGN KEY (`usuario2_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE;

--
-- Restrições para tabelas `denuncias`
--
ALTER TABLE `denuncias`
  ADD CONSTRAINT `fk_den_denunciado` FOREIGN KEY (`denunciado_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_den_denunciante` FOREIGN KEY (`denunciante_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_den_obra` FOREIGN KEY (`obra_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `favoritos`
--
ALTER TABLE `favoritos`
  ADD CONSTRAINT `fk_favoritos_obra` FOREIGN KEY (`obras_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_favoritos_usuario` FOREIGN KEY (`leitor_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `grupos`
--
ALTER TABLE `grupos`
  ADD CONSTRAINT `fk_grupo_criador` FOREIGN KEY (`criador_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `grupo_membros`
--
ALTER TABLE `grupo_membros`
  ADD CONSTRAINT `fk_gm_grupo` FOREIGN KEY (`grupo_ID`) REFERENCES `grupos` (`ID_grupo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_gm_user` FOREIGN KEY (`usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `grupo_mensagens`
--
ALTER TABLE `grupo_mensagens`
  ADD CONSTRAINT `fk_gmsg_grupo` FOREIGN KEY (`grupo_ID`) REFERENCES `grupos` (`ID_grupo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_gmsg_user` FOREIGN KEY (`remetente_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `mensagens`
--
ALTER TABLE `mensagens`
  ADD CONSTRAINT `fk_msg_conv` FOREIGN KEY (`conversa_ID`) REFERENCES `conversas` (`ID_conversa`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_msg_obra` FOREIGN KEY (`obra_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_msg_rem` FOREIGN KEY (`remetente_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE;

--
-- Restrições para tabelas `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD CONSTRAINT `fk_notif_de_usuario` FOREIGN KEY (`de_usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notif_obra` FOREIGN KEY (`obra_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notif_usuario` FOREIGN KEY (`usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `obra_visualizacoes`
--
ALTER TABLE `obra_visualizacoes`
  ADD CONSTRAINT `fk_view_obra` FOREIGN KEY (`obra_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_view_user` FOREIGN KEY (`usuario_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `seguidores`
--
ALTER TABLE `seguidores`
  ADD CONSTRAINT `fk_seg_seguido` FOREIGN KEY (`seguido_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_seg_seguidor` FOREIGN KEY (`seguidor_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `webcomics`
--
ALTER TABLE `webcomics`
  ADD CONSTRAINT `fk_webcomics_criador` FOREIGN KEY (`criador_ID`) REFERENCES `usuarios` (`ID_usuarios`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `webcomics_tags`
--
ALTER TABLE `webcomics_tags`
  ADD CONSTRAINT `fk_webcomics_tags_obra` FOREIGN KEY (`obras_ID`) REFERENCES `webcomics` (`ID_obra`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_webcomics_tags_tag` FOREIGN KEY (`tag_ID`) REFERENCES `tags` (`ID_tags`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
