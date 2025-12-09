{-
-- my-pandoc
-- File description:
-- Main - CLI entry point
-}

module Main (main) where

import Data.Maybe (fromMaybe)
import System.Exit (exitWith, ExitCode(ExitFailure))
import System.IO (hPutStrLn, openFile, IOMode(WriteMode))
import Options.Applicative

import Conf (confParser, Conf(..))
import ConfUtils (getFormat)
import Encode (encode)
import Decode (decode)


main :: IO ()
main = do
    conf <- execParser (info (confParser <**> helper) $ 
        fullDesc <> progDesc "Convert documents between XML, JSON, and Markdown formats" 
                 <> header "my-pandoc - A modern document converter"
                 <> failureCode 84)
    content <- readFile $ inputFile conf
    let confWithFormat = getFormat conf content
    handle <- openFile (fromMaybe "/dev/stdout" $ outputFile conf) WriteMode
    case decode confWithFormat content of
        Nothing -> do
            hPutStrLn handle "Error: Failed to parse input document. Check format and syntax."
            exitWith $ ExitFailure 84
        Just document -> hPutStrLn handle $ encode confWithFormat document
