local M = {}

--- Makes cmp-nvim-lsp honor client-side LSP commands
function M.setup()
	local source = require('cmp_nvim_lsp.source')

	source.execute = function(self, item, callback)
		if item.command then
			self.client:exec_cmd(item.command)
		end
		callback()
	end
end

return M
