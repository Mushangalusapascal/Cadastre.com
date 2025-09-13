-- phpMyAdmin SQL Dump
-- version 3.4.10.1
-- http://www.phpmyadmin.net
--
-- Client: localhost
-- Généré le : Mar 02 Septembre 2025 à 10:00
-- Version du serveur: 5.5.20
-- Version de PHP: 5.3.10

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `cadastre`
--

-- --------------------------------------------------------

--
-- Structure de la table `cada`
--

CREATE TABLE IF NOT EXISTS `cada` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `CROQUI` varchar(1000) NOT NULL,
  `CADASTRE` varchar(1000) NOT NULL,
  `USAGE` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=3 ;

--
-- Contenu de la table `cada`
--

INSERT INTO `cada` (`ID`, `CROQUI`, `CADASTRE`, `USAGE`) VALUES
(1, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf', ''),
(2, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf', '');

-- --------------------------------------------------------

--
-- Structure de la table `cadastre`
--

CREATE TABLE IF NOT EXISTS `cadastre` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `PV` varchar(1000) NOT NULL,
  `RAPPORT` varchar(1000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `cadastre`
--

INSERT INTO `cadastre` (`ID`, `PV`, `RAPPORT`) VALUES
(1, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `dossier`
--

CREATE TABLE IF NOT EXISTS `dossier` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `TERRE` varchar(2000) NOT NULL,
  `TRAVAUX` varchar(2000) NOT NULL,
  `AUTRE` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=128 ;

--
-- Contenu de la table `dossier`
--

INSERT INTO `dossier` (`ID`, `TERRE`, `TRAVAUX`, `AUTRE`) VALUES
(124, 'BETAMANI GBOISO Moise.pdf', '', ''),
(125, 'CHAPITRE PREMIER.pdf', '', ''),
(126, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf', ''),
(127, 'CHAPITRE PREMIER.pdf', 'CURRICULUM VITAE ET MOTIVATION.pdf', 'COMPLEXE SCOLAIRE LA PAIX DU CÅ’UR  LISTE COTE_030348.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `tcontentieux`
--

CREATE TABLE IF NOT EXISTS `tcontentieux` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `RAPPORT` varchar(2000) NOT NULL,
  `PV` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=3 ;

--
-- Contenu de la table `tcontentieux`
--

INSERT INTO `tcontentieux` (`ID`, `RAPPORT`, `PV`) VALUES
(1, 'BETAMANI GBOISO Moise.pdf', ''),
(2, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `tdivision_personnel`
--

CREATE TABLE IF NOT EXISTS `tdivision_personnel` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `RAPPORT_DIVISION` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Structure de la table `tdocumentation`
--

CREATE TABLE IF NOT EXISTS `tdocumentation` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `CROQUIS` varchar(255) NOT NULL,
  `CADASTRE` varchar(255) NOT NULL,
  `FILLE_USAGE` varchar(255) NOT NULL,
  `PARCELLAIRE` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=10 ;

--
-- Contenu de la table `tdocumentation`
--

INSERT INTO `tdocumentation` (`ID`, `CROQUIS`, `CADASTRE`, `FILLE_USAGE`, `PARCELLAIRE`) VALUES
(9, 'BETAMANI GBOISO Moise.pdf', 'COMPLEXE SCOLAIRE LA PAIX DU CÅ’UR  LISTE COTE_030348.pdf', 'CHAPITRE PREMIER.pdf', 'CURRICULUM VITAE ET MOTIVATION.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `tdomaine`
--

CREATE TABLE IF NOT EXISTS `tdomaine` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `DEMANDE_TERRE` varchar(200) NOT NULL,
  `DEMANDE_TRAVAUX` varchar(200) NOT NULL,
  `DOSSIER` varchar(200) NOT NULL,
  `CONTRAT_LOCATION` varchar(200) NOT NULL,
  `CONTRAT_OCCUPATION` varchar(200) NOT NULL,
  `PERFETUELLE` varchar(200) NOT NULL,
  `HYPOTHEQUE` varchar(200) NOT NULL,
  `EMPHYTEOSE` varchar(200) NOT NULL,
  `USURDRUIT` varchar(200) NOT NULL,
  `PRECAIRE` varchar(200) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=3 ;

--
-- Contenu de la table `tdomaine`
--

INSERT INTO `tdomaine` (`ID`, `DEMANDE_TERRE`, `DEMANDE_TRAVAUX`, `DOSSIER`, `CONTRAT_LOCATION`, `CONTRAT_OCCUPATION`, `PERFETUELLE`, `HYPOTHEQUE`, `EMPHYTEOSE`, `USURDRUIT`, `PRECAIRE`) VALUES
(2, 'BETAMANI GBOISO Moise.pdf', '', '', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Structure de la table `tenregistrement`
--

CREATE TABLE IF NOT EXISTS `tenregistrement` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `CERTIFICA` varchar(2000) NOT NULL,
  `MUTATION` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `tenregistrement`
--

INSERT INTO `tenregistrement` (`ID`, `CERTIFICA`, `MUTATION`) VALUES
(1, 'BETAMANI GBOISO Moise.pdf', 'CHAPITRE PREMIER.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `tfociere`
--

CREATE TABLE IF NOT EXISTS `tfociere` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `RAPPORT` varchar(2000) NOT NULL,
  `PV_EXPERTIRE` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `tfociere`
--

INSERT INTO `tfociere` (`ID`, `RAPPORT`, `PV_EXPERTIRE`) VALUES
(1, 'CHAPITRE PREMIER.pdf', 'BETAMANI GBOISO Moise.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `tpocilce_fociere`
--

CREATE TABLE IF NOT EXISTS `tpocilce_fociere` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `RAPPORT` varchar(2000) NOT NULL,
  `PV` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `tpocilce_fociere`
--

INSERT INTO `tpocilce_fociere` (`ID`, `RAPPORT`, `PV`) VALUES
(1, 'COMPLEXE SCOLAIRE LA PAIX DU CÅ’UR  LISTE COTE_030348.pdf', 'BETAMANI GBOISO Moise.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `ttaxation`
--

CREATE TABLE IF NOT EXISTS `ttaxation` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `BORDEREAU` varchar(2000) NOT NULL,
  `FRAIS` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Structure de la table `tthenique`
--

CREATE TABLE IF NOT EXISTS `tthenique` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `PV_THENIQUE` varchar(2000) NOT NULL,
  `RAPPORT` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Structure de la table `ttitre_personnel`
--

CREATE TABLE IF NOT EXISTS `ttitre_personnel` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `RAPPORT_TITRE` varchar(2000) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `ttitre_personnel`
--

INSERT INTO `ttitre_personnel` (`ID`, `RAPPORT_TITRE`) VALUES
(1, 'BETAMANI GBOISO Moise.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE IF NOT EXISTS `user` (
  `ID` int(255) NOT NULL AUTO_INCREMENT,
  `FONCTION` varchar(255) NOT NULL,
  `MDP` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=5 ;

--
-- Contenu de la table `user`
--

INSERT INTO `user` (`ID`, `FONCTION`, `MDP`) VALUES
(1, 'CONSERVATEUR', 'SU/122225'),
(2, 'CHEF DE BUREAU TECHNIQUE', 'SU/12226'),
(3, 'CHEF DE BUREAUX DOCUMENT', 'SU/122227'),
(4, 'CHEF DE DIVISION', 'SU/12228');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
