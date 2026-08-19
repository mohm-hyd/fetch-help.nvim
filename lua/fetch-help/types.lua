---@meta


---@class GithubSource
---@field name string
---@field fetcher "github"
---@field repo string
---@field branch string
---@field doc_path string
---@field format "rst"|"markdown"
---@field extension string

---@class MediaWikiSource
---@field name string
---@field fetcher "mediawiki"
---@field project_url string
---@field endpoint string
---@field format "html"

---@alias Source
---| GithubSource
---| MediaWikiSource

---@alias Fetcher
---| "github"
---| "mediawiki"

---@alias Format
---| "rst"
---| "markdown"
---| "html"

---@class GithubDocument
---@field source GithubSource
---@field page string
---@field tag string
---@field raw string?
---@field content Block[]?
---@field output string?

---@class MediaWikiDocument
---@field source MediaWikiSource
---@field page string
---@field tag string
---@field raw string?
---@field content Block[]?
---@field output string?

---@alias Document
---|GithubDocument
---|MediaWikiDocument

---@class OpenRequest
---@field source string
---@field page string
