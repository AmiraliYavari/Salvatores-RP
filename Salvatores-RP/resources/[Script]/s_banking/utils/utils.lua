-- ==================== Initialize Locales ====================
local localesTable

localesTable = {}
Locales = localesTable

-- ==================== Key Bindings Table ====================
-- Maps keyboard keys to their FiveM control IDs
local keysTable = {}

-- Function Keys
keysTable.ESC = 322
keysTable.F1 = 288
keysTable.F2 = 289
keysTable.F3 = 170
keysTable.F5 = 166
keysTable.F6 = 167
keysTable.F7 = 168
keysTable.F8 = 169
keysTable.F9 = 56
keysTable.F10 = 57

-- Number Row
keysTable["~"] = 243
keysTable["1"] = 157
keysTable["2"] = 158
keysTable["3"] = 160
keysTable["4"] = 164
keysTable["5"] = 165
keysTable["6"] = 159
keysTable["7"] = 161
keysTable["8"] = 162
keysTable["9"] = 163
keysTable["-"] = 84
keysTable["="] = 83

-- Special Keys
keysTable.BACKSPACE = 177
keysTable.TAB = 37
keysTable.ENTER = 18
keysTable.CAPS = 137
keysTable.LEFTSHIFT = 21
keysTable.LEFTCTRL = 36
keysTable.LEFTALT = 19
keysTable.SPACE = 22
keysTable.RIGHTCTRL = 70

-- Letter Keys (QWERTY Layout)
keysTable.Q = 44
keysTable.W = 32
keysTable.E = 38
keysTable.R = 45
keysTable.T = 245
keysTable.Y = 246
keysTable.U = 303
keysTable.P = 199
keysTable.A = 34
keysTable.S = 8
keysTable.D = 9
keysTable.F = 23
keysTable.G = 47
keysTable.H = 74
keysTable.K = 311
keysTable.L = 182
keysTable.Z = 20
keysTable.X = 73
keysTable.C = 26
keysTable.V = 0
keysTable.B = 29
keysTable.N = 249
keysTable.M = 244

-- Bracket Keys
keysTable["["] = 39
keysTable["]"] = 40

-- Punctuation
keysTable[","] = 82
keysTable["."] = 81

-- Navigation Keys
keysTable.HOME = 213
keysTable.PAGEUP = 10
keysTable.PAGEDOWN = 11
keysTable.DELETE = 178
keysTable.LEFT = 174
keysTable.RIGHT = 175
keysTable.TOP = 27
keysTable.DOWN = 173

-- Numpad Keys
keysTable.NENTER = 201
keysTable.N4 = 108
keysTable.N5 = 60
keysTable.N6 = 107
keysTable["N+"] = 96
keysTable["N-"] = 97
keysTable.N7 = 117
keysTable.N8 = 61
keysTable.N9 = 118

-- Assign Keys table to global
Keys = keysTable

-- ==================== Function: Get Translation ====================
-- Retrieves a localized string from the Locales table
-- @param key: Translation key
-- @param ...: Optional format parameters
-- @return: Translated string or error message
function getTranslation(key, ...)
    local localeTable, configLang, translationExists, localeExists
    local stringFormatFunc, translatedText, formatArgs1, formatArgs2, formatArgs3
    local errorMessage, languageName, errorSeparator, translationKey, errorSuffix
    local localeErrorPrefix, localeErrorSuffix

    -- Check if locale exists for configured language
    localeTable = Locales
    configLang = Config.Language
    localeExists = localeTable[configLang]

    if nil ~= localeExists then
        -- Check if translation exists for this key
        localeTable = Locales
        configLang = Config.Language
        translationExists = localeTable[configLang]
        translationExists = translationExists[key]

        if nil ~= translationExists then
            -- Format and return the translation
            stringFormatFunc = string.format
            localeTable = Locales
            configLang = Config.Language
            translatedText = localeTable[configLang]
            translatedText = translatedText[key]
            formatArgs1, formatArgs2, formatArgs3 = ...
            return stringFormatFunc(translatedText, formatArgs1, formatArgs2, formatArgs3)
        else
            -- Translation key doesn't exist
            errorMessage = "Translation ["
            languageName = Config.Language
            errorSeparator = "]["
            translationKey = key
            errorSuffix = "] does not exist"
            errorMessage = errorMessage .. languageName .. errorSeparator .. translationKey .. errorSuffix
            return errorMessage
        end
    else
        -- Locale doesn't exist for this language
        localeErrorPrefix = "Locale ["
        languageName = Config.Language
        localeErrorSuffix = "] does not exist"
        errorMessage = localeErrorPrefix .. languageName .. localeErrorSuffix
        return errorMessage
    end
end

-- Assign function to global shorthand
_ = getTranslation

-- ==================== Function: Get Uppercase Translation ====================
-- Gets translation and capitalizes the first letter
-- @param key: Translation key
-- @param ...: Optional format parameters
-- @return: Capitalized translated string
function getUppercaseTranslation(key, ...)
    local toStringFunc, translationFunc, translationKey, formatArgs1, formatArgs2
    local translatedString, gsubFunc, gsubPattern, upperFunc
    local result1, result2, result3, result4

    toStringFunc = tostring
    translationFunc = _
    translationKey = key
    formatArgs1, formatArgs2 = ...
    translatedString = translationFunc(translationKey, formatArgs1, formatArgs2)
    gsubFunc = translatedString.gsub
    gsubPattern = "^%l" -- Pattern to match first lowercase letter
    upperFunc = string.upper
    result1, result2, result3, result4 = gsubFunc(translatedString, gsubPattern, upperFunc)

    return toStringFunc(result1, result2, result3, result4)
end

-- Assign function to global
_U = getUppercaseTranslation

-- ==================== Function: Debug Logger ====================
-- Prints debug messages if Config.Debug is enabled
-- @param ...: Variable number of arguments to log
function debugLog(...)
    local debugEnabled, argsArray, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8
    local outputString, startIndex, endIndex, step, loopIndex
    local typeFunc, argValue, argType, concatenatedString, jsonLib, encodeFunc
    local encodedTable, toStringFunc, convertedValue, stringValue, spaceSeparator
    local arrayLength, printFunc, debugPrefix, fullMessage

    -- Check if debug mode is enabled
    debugEnabled = Config.Debug
    if debugEnabled then
        -- Convert variadic args to array
        argsArray = {}
        arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8 = ...
        argsArray[1] = arg1
        argsArray[2] = arg2
        argsArray[3] = arg3
        argsArray[4] = arg4
        argsArray[5] = arg5
        argsArray[6] = arg6
        argsArray[7] = arg7
        argsArray[8] = arg8

        -- Build output string
        outputString = ""
        startIndex = 1
        endIndex = #argsArray
        step = 1

        for loopIndex = startIndex, endIndex, step do
            typeFunc = type
            argValue = argsArray[loopIndex]
            argType = typeFunc(argValue)

            -- Handle table type - encode as JSON
            if "table" == argType then
                concatenatedString = outputString
                jsonLib = json
                encodeFunc = jsonLib.encode
                encodedTable = argsArray[loopIndex]
                encodedTable = encodeFunc(encodedTable)
                concatenatedString = concatenatedString .. encodedTable
                outputString = concatenatedString
            else
                typeFunc = type
                argValue = argsArray[loopIndex]
                argType = typeFunc(argValue)

                -- Handle non-string types - convert to string
                if "string" ~= argType then
                    concatenatedString = outputString
                    toStringFunc = tostring
                    convertedValue = argsArray[loopIndex]
                    convertedValue = toStringFunc(convertedValue)
                    concatenatedString = concatenatedString .. convertedValue
                    outputString = concatenatedString
                else
                    -- Handle string type - append directly
                    concatenatedString = outputString
                    stringValue = argsArray[loopIndex]
                    concatenatedString = concatenatedString .. stringValue
                    outputString = concatenatedString
                end
            end

            -- Add space separator between arguments (except for last one)
            arrayLength = #argsArray
            if loopIndex ~= arrayLength then
                concatenatedString = outputString
                spaceSeparator = " "
                concatenatedString = concatenatedString .. spaceSeparator
                outputString = concatenatedString
            end
        end

        -- Print debug message
        printFunc = print
        debugPrefix = "^3[DEBUG]^0: "
        fullMessage = debugPrefix .. outputString
        printFunc(fullMessage)
    end
end

-- Assign function to global
Debug = debugLog

-- ==================== Function: Error Logger ====================
-- Prints error messages to console
-- @param ...: Variable number of arguments to log
function errorLog(...)
    local argsArray, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8
    local outputString, startIndex, endIndex, step, loopIndex
    local typeFunc, argValue, argType, concatenatedString, jsonLib, encodeFunc
    local encodedTable, toStringFunc, convertedValue, stringValue, spaceSeparator
    local arrayLength, printFunc, errorPrefix, fullMessage

    -- Convert variadic args to array
    argsArray = {}
    arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8 = ...
    argsArray[1] = arg1
    argsArray[2] = arg2
    argsArray[3] = arg3
    argsArray[4] = arg4
    argsArray[5] = arg5
    argsArray[6] = arg6
    argsArray[7] = arg7
    argsArray[8] = arg8

    -- Build output string
    outputString = ""
    startIndex = 1
    endIndex = #argsArray
    step = 1

    for loopIndex = startIndex, endIndex, step do
        typeFunc = type
        argValue = argsArray[loopIndex]
        argType = typeFunc(argValue)

        -- Handle table type - encode as JSON
        if "table" == argType then
            concatenatedString = outputString
            jsonLib = json
            encodeFunc = jsonLib.encode
            encodedTable = argsArray[loopIndex]
            encodedTable = encodeFunc(encodedTable)
            concatenatedString = concatenatedString .. encodedTable
            outputString = concatenatedString
        else
            typeFunc = type
            argValue = argsArray[loopIndex]
            argType = typeFunc(argValue)

            -- Handle non-string types - convert to string
            if "string" ~= argType then
                concatenatedString = outputString
                toStringFunc = tostring
                convertedValue = argsArray[loopIndex]
                convertedValue = toStringFunc(convertedValue)
                concatenatedString = concatenatedString .. convertedValue
                outputString = concatenatedString
            else
                -- Handle string type - append directly
                concatenatedString = outputString
                stringValue = argsArray[loopIndex]
                concatenatedString = concatenatedString .. stringValue
                outputString = concatenatedString
            end
        end

        -- Add space separator between arguments (except for last one)
        arrayLength = #argsArray
        if loopIndex ~= arrayLength then
            concatenatedString = outputString
            spaceSeparator = " "
            concatenatedString = concatenatedString .. spaceSeparator
            outputString = concatenatedString
        end
    end

    -- Print error message
    printFunc = print
    errorPrefix = "^1[ERROR]^0: "
    fullMessage = errorPrefix .. outputString
    printFunc(fullMessage)
end

-- Assign function to global
Error = errorLog

-- ==================== Function: Warning Logger ====================
-- Prints warning messages to console
-- @param ...: Variable number of arguments to log
function warningLog(...)
    local argsArray, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8
    local outputString, startIndex, endIndex, step, loopIndex
    local typeFunc, argValue, argType, concatenatedString, jsonLib, encodeFunc
    local encodedTable, toStringFunc, convertedValue, stringValue, spaceSeparator
    local arrayLength, printFunc, warningPrefix, fullMessage

    -- Convert variadic args to array
    argsArray = {}
    arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8 = ...
    argsArray[1] = arg1
    argsArray[2] = arg2
    argsArray[3] = arg3
    argsArray[4] = arg4
    argsArray[5] = arg5
    argsArray[6] = arg6
    argsArray[7] = arg7
    argsArray[8] = arg8

    -- Build output string
    outputString = ""
    startIndex = 1
    endIndex = #argsArray
    step = 1

    for loopIndex = startIndex, endIndex, step do
        typeFunc = type
        argValue = argsArray[loopIndex]
        argType = typeFunc(argValue)

        -- Handle table type - encode as JSON
        if "table" == argType then
            concatenatedString = outputString
            jsonLib = json
            encodeFunc = jsonLib.encode
            encodedTable = argsArray[loopIndex]
            encodedTable = encodeFunc(encodedTable)
            concatenatedString = concatenatedString .. encodedTable
            outputString = concatenatedString
        else
            typeFunc = type
            argValue = argsArray[loopIndex]
            argType = typeFunc(argValue)

            -- Handle non-string types - convert to string
            if "string" ~= argType then
                concatenatedString = outputString
                toStringFunc = tostring
                convertedValue = argsArray[loopIndex]
                convertedValue = toStringFunc(convertedValue)
                concatenatedString = concatenatedString .. convertedValue
                outputString = concatenatedString
            else
                -- Handle string type - append directly
                concatenatedString = outputString
                stringValue = argsArray[loopIndex]
                concatenatedString = concatenatedString .. stringValue
                outputString = concatenatedString
            end
        end

        -- Add space separator between arguments (except for last one)
        arrayLength = #argsArray
        if loopIndex ~= arrayLength then
            concatenatedString = outputString
            spaceSeparator = " "
            concatenatedString = concatenatedString .. spaceSeparator
            outputString = concatenatedString
        end
    end

    -- Print warning message
    printFunc = print
    warningPrefix = "^3[WARNING]^0: "
    fullMessage = warningPrefix .. outputString
    printFunc(fullMessage)
end

-- Assign function to global
Warning = warningLog
