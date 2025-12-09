{-
-- my-pandoc
-- File description:
-- WebServer - Web interface for document conversion
-}

{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Web.Scotty
import Network.Wai.Middleware.Cors
import Network.Wai.Middleware.RequestLogger (logStdoutDev)
import Data.Aeson (object, (.=), Value)
import qualified Data.Text.Lazy as TL
import qualified Data.Text as T
import Control.Monad.IO.Class (liftIO)

import Conf (Conf(..), DocumentFormat(..))
import ConfUtils (getFormat)
import Decode (decode)
import Encode (encode)

main :: IO ()
main = do
    putStrLn "Starting my-pandoc web server on http://localhost:3000"
    putStrLn "Open your browser and navigate to http://localhost:3000"
    scotty 3000 $ do
        middleware logStdoutDev
        middleware simpleCors

        -- Serve the HTML interface
        get "/" $ do
            html $ TL.pack htmlInterface

        -- API endpoint for conversion
        post "/convert" $ do
            inputText <- param "input"
            inputFmt <- param "inputFormat" :: ActionM String
            outputFmt <- param "outputFormat" :: ActionM String
            
            let inFormat = case inputFmt of
                    "xml" -> Just XML
                    "json" -> Just JSON
                    "markdown" -> Just Markdown
                    _ -> Nothing
                outFormat = case outputFmt of
                    "xml" -> XML
                    "json" -> JSON
                    "markdown" -> Markdown
                    _ -> Markdown
                
                conf = Conf {
                    inputFile = "",
                    outputFile = Nothing,
                    inputFormat = inFormat,
                    outputFormat = outFormat
                }
                
                confWithFormat = if inFormat == Nothing 
                                 then getFormat conf (T.unpack inputText)
                                 else conf
            
            case decode confWithFormat (T.unpack inputText) of
                Nothing -> json $ object ["error" .= ("Failed to parse input" :: String)]
                Just document -> do
                    let result = encode confWithFormat document
                    json $ object ["output" .= result]

htmlInterface :: String
htmlInterface = unlines [
    "<!DOCTYPE html>",
    "<html lang='en'>",
    "<head>",
    "    <meta charset='UTF-8'>",
    "    <meta name='viewport' content='width=device-width, initial-scale=1.0'>",
    "    <title>my-pandoc - Document Converter</title>",
    "    <style>",
    "        * { margin: 0; padding: 0; box-sizing: border-box; }",
    "        body {",
    "            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;",
    "            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);",
    "            min-height: 100vh;",
    "            padding: 20px;",
    "        }",
    "        .container {",
    "            max-width: 1400px;",
    "            margin: 0 auto;",
    "            background: white;",
    "            border-radius: 20px;",
    "            box-shadow: 0 20px 60px rgba(0,0,0,0.3);",
    "            overflow: hidden;",
    "        }",
    "        header {",
    "            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);",
    "            color: white;",
    "            padding: 30px;",
    "            text-align: center;",
    "        }",
    "        h1 { font-size: 2.5em; margin-bottom: 10px; }",
    "        .subtitle { opacity: 0.9; font-size: 1.1em; }",
    "        .content { padding: 30px; }",
    "        .converter {",
    "            display: grid;",
    "            grid-template-columns: 1fr 1fr;",
    "            gap: 20px;",
    "            margin-bottom: 20px;",
    "        }",
    "        .panel {",
    "            display: flex;",
    "            flex-direction: column;",
    "        }",
    "        .panel-header {",
    "            display: flex;",
    "            justify-content: space-between;",
    "            align-items: center;",
    "            margin-bottom: 10px;",
    "        }",
    "        label { font-weight: 600; color: #333; font-size: 1.1em; }",
    "        select {",
    "            padding: 8px 12px;",
    "            border: 2px solid #667eea;",
    "            border-radius: 8px;",
    "            font-size: 1em;",
    "            cursor: pointer;",
    "            background: white;",
    "        }",
    "        textarea {",
    "            width: 100%;",
    "            height: 400px;",
    "            padding: 15px;",
    "            border: 2px solid #e0e0e0;",
    "            border-radius: 10px;",
    "            font-family: 'Courier New', monospace;",
    "            font-size: 14px;",
    "            resize: vertical;",
    "            transition: border-color 0.3s;",
    "        }",
    "        textarea:focus {",
    "            outline: none;",
    "            border-color: #667eea;",
    "        }",
    "        .controls {",
    "            display: flex;",
    "            gap: 15px;",
    "            justify-content: center;",
    "            margin-top: 20px;",
    "        }",
    "        button {",
    "            padding: 15px 40px;",
    "            font-size: 1.1em;",
    "            font-weight: 600;",
    "            border: none;",
    "            border-radius: 10px;",
    "            cursor: pointer;",
    "            transition: all 0.3s;",
    "        }",
    "        .btn-convert {",
    "            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);",
    "            color: white;",
    "        }",
    "        .btn-convert:hover {",
    "            transform: translateY(-2px);",
    "            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.4);",
    "        }",
    "        .btn-clear {",
    "            background: #f0f0f0;",
    "            color: #333;",
    "        }",
    "        .btn-clear:hover {",
    "            background: #e0e0e0;",
    "        }",
    "        .error {",
    "            background: #fee;",
    "            color: #c33;",
    "            padding: 15px;",
    "            border-radius: 10px;",
    "            margin-top: 20px;",
    "            display: none;",
    "        }",
    "        .examples {",
    "            margin-top: 30px;",
    "            padding: 20px;",
    "            background: #f8f9fa;",
    "            border-radius: 10px;",
    "        }",
    "        .examples h3 { margin-bottom: 15px; color: #667eea; }",
    "        .example-btn {",
    "            padding: 10px 20px;",
    "            margin: 5px;",
    "            background: white;",
    "            border: 2px solid #667eea;",
    "            color: #667eea;",
    "            border-radius: 8px;",
    "            cursor: pointer;",
    "            font-size: 0.9em;",
    "        }",
    "        .example-btn:hover {",
    "            background: #667eea;",
    "            color: white;",
    "        }",
    "        @media (max-width: 768px) {",
    "            .converter { grid-template-columns: 1fr; }",
    "        }",
    "    </style>",
    "</head>",
    "<body>",
    "    <div class='container'>",
    "        <header>",
    "            <h1>🔄 my-pandoc</h1>",
    "            <p class='subtitle'>Convert documents between XML, JSON, and Markdown</p>",
    "        </header>",
    "        <div class='content'>",
    "            <div class='converter'>",
    "                <div class='panel'>",
    "                    <div class='panel-header'>",
    "                        <label>Input</label>",
    "                        <select id='inputFormat'>",
    "                            <option value='auto'>Auto-detect</option>",
    "                            <option value='markdown'>Markdown</option>",
    "                            <option value='json'>JSON</option>",
    "                            <option value='xml'>XML</option>",
    "                        </select>",
    "                    </div>",
    "                    <textarea id='input' placeholder='Paste your document here...'></textarea>",
    "                </div>",
    "                <div class='panel'>",
    "                    <div class='panel-header'>",
    "                        <label>Output</label>",
    "                        <select id='outputFormat'>",
    "                            <option value='json'>JSON</option>",
    "                            <option value='xml'>XML</option>",
    "                            <option value='markdown'>Markdown</option>",
    "                        </select>",
    "                    </div>",
    "                    <textarea id='output' placeholder='Converted document will appear here...' readonly></textarea>",
    "                </div>",
    "            </div>",
    "            <div class='controls'>",
    "                <button class='btn-convert' onclick='convert()'>Convert</button>",
    "                <button class='btn-clear' onclick='clearAll()'>Clear</button>",
    "            </div>",
    "            <div class='error' id='error'></div>",
    "            <div class='examples'>",
    "                <h3>Quick Examples</h3>",
    "                <button class='example-btn' onclick='loadExample(\"markdown\")'>Markdown Example</button>",
    "                <button class='example-btn' onclick='loadExample(\"json\")'>JSON Example</button>",
    "                <button class='example-btn' onclick='loadExample(\"xml\")'>XML Example</button>",
    "            </div>",
    "        </div>",
    "    </div>",
    "    <script>",
    "        const examples = {",
    "            markdown: `---",
    "title: Sample Document",
    "author: John Doe",
    "date: 2025-11-20",
    "---",
    "",
    "## Introduction",
    "",
    "This is a **sample document** with *various* formatting options.`,",
    "            json: `{",
    "    \\\"header\\\": {",
    "        \\\"title\\\": \\\"Sample Document\\\",",
    "        \\\"author\\\": \\\"John Doe\\\",",
    "        \\\"date\\\": \\\"2025-11-20\\\"",
    "    }",
    "}`,",
    "            xml: `<document>",
    "    <header title=\\\"Sample Document\\\">",
    "      <author>John Doe</author>",
    "      <date>2025-11-20</date>",
    "    </header>",
    "</document>`",
    "        };",
    "",
    "        function loadExample(type) {",
    "            document.getElementById('input').value = examples[type];",
    "            document.getElementById('inputFormat').value = type;",
    "        }",
    "",
    "        function clearAll() {",
    "            document.getElementById('input').value = '';",
    "            document.getElementById('output').value = '';",
    "            document.getElementById('error').style.display = 'none';",
    "        }",
    "",
    "        async function convert() {",
    "            const input = document.getElementById('input').value;",
    "            const inputFormat = document.getElementById('inputFormat').value;",
    "            const outputFormat = document.getElementById('outputFormat').value;",
    "            const errorDiv = document.getElementById('error');",
    "",
    "            if (!input.trim()) {",
    "                errorDiv.textContent = 'Please enter some input text';",
    "                errorDiv.style.display = 'block';",
    "                return;",
    "            }",
    "",
    "            try {",
    "                const formData = new URLSearchParams();",
    "                formData.append('input', input);",
    "                formData.append('inputFormat', inputFormat);",
    "                formData.append('outputFormat', outputFormat);",
    "",
    "                const response = await fetch('/convert', {",
    "                    method: 'POST',",
    "                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },",
    "                    body: formData",
    "                });",
    "",
    "                const data = await response.json();",
    "",
    "                if (data.error) {",
    "                    errorDiv.textContent = data.error;",
    "                    errorDiv.style.display = 'block';",
    "                    document.getElementById('output').value = '';",
    "                } else {",
    "                    document.getElementById('output').value = data.output;",
    "                    errorDiv.style.display = 'none';",
    "                }",
    "            } catch (error) {",
    "                errorDiv.textContent = 'Error: ' + error.message;",
    "                errorDiv.style.display = 'block';",
    "            }",
    "        }",
    "    </script>",
    "</body>",
    "</html>"
    ]
