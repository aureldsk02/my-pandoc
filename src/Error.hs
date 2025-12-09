{-
-- my-pandoc
-- File description:
-- Error - Error handling utilities
-}

module Error (ParseError(..), showParseError) where

-- | Represents parsing errors with context
data ParseError = ParseError {
    errorMessage :: String,
    errorPosition :: Maybe Int,
    errorContext :: Maybe String
} deriving (Show, Eq)

-- | Format a parse error for display
showParseError :: ParseError -> String
showParseError (ParseError msg pos ctx) =
    "Parse Error: " ++ msg ++
    maybe "" (\p -> " at position " ++ show p) pos ++
    maybe "" (\c -> "\nContext: " ++ c) ctx
