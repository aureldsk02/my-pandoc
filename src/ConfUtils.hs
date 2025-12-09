{-
-- my-pandoc
-- File description:
-- ConfUtils - Configuration utilities and format detection
-}

module ConfUtils (getFormat) where

import Conf (Conf(..), DocumentFormat(..))
import Data.List (isSuffixOf)

-- | Auto-detect input format from file content or extension
getFormat :: Conf -> String -> Conf
getFormat conf@(Conf{inputFormat=Just _}) _ = conf
getFormat conf content
    | take 1 content == "<" = conf {inputFormat = Just XML}
    | take 1 content == "{" = conf {inputFormat = Just JSON}
    | take 3 content == "---" = conf {inputFormat = Just Markdown}
    | ".xml" `isSuffixOf` inputFile conf = conf {inputFormat = Just XML}
    | ".json" `isSuffixOf` inputFile conf = conf {inputFormat = Just JSON}
    | ".md" `isSuffixOf` inputFile conf || ".markdown" `isSuffixOf` inputFile conf = conf {inputFormat = Just Markdown}
    | otherwise = conf
