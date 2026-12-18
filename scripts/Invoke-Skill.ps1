<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-online-game-g1-g234-compliance.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-online-game-g1-g234-compliance'
)

$ErrorActionPreference = 'Stop'
$SkillId = '090'
$SkillSlug = 'dgt-online-game-g1-g234-compliance'
$RepoUrl = 'https://github.com/vbc-official/dgt-online-game-g1-g234-compliance.git'

$RequiredInputs = @(
    @{ Field = 'Tài liệu thiết kế game (GDD)'; Detail = 'Mô tả cơ chế tương tác (PvP/PvE, chat, giao dịch vật phẩm), cốt truyện, hình ảnh nhân vật và bản đồ trong game.' },
    @{ Field = 'Hồ sơ bản quyền game'; Detail = 'Giấy chứng nhận đăng ký quyền tác giả hoặc Hợp đồng ủy quyền/li-xăng phát hành tại Việt Nam từ studio nước ngoài.' },
    @{ Field = 'Hạ tầng kỹ thuật & thanh toán'; Detail = 'Phương án đặt máy chủ tại Việt Nam, hệ thống xác thực SĐT, đếm giờ chơi trẻ em và kết nối cổng thanh toán hợp pháp.' },
    @{ Field = 'Thông tin doanh nghiệp phát hành'; Detail = 'ĐKKD có ngành nghề cung cấp dịch vụ trò chơi điện tử trên mạng, nhân sự quản trị và phương án kỹ thuật.' }
)
$Checklist = @(
    'Bảng phân loại nhóm game (G1/G2/G3/G4) và báo cáo rà soát nội dung nhạy cảm trong game.',
    'Hồ sơ xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử theo NĐ 147/2024/NĐ-CP.',
    'Hồ sơ phê duyệt kịch bản game G1 hoặc Thông báo phát hành game G2/G3/G4 kèm video/ảnh gameplay.',
    'Checklist tích hợp kỹ thuật trong game (xác thực SĐT, đếm giờ chơi <18 tuổi, nhãn độ tuổi, khuyến cáo sức khỏe).'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại chính xác nhóm game G1, G2, G3 hay G4'; Actions = @('Xác định game G1 (nhiều người chơi tương tác với nhau thông qua hệ thống máy chủ của doanh nghiệp), G2 (chỉ tương tác giữa người chơi và máy chủ), G3 (nhiều người chơi nhưng không qua máy chủ), G4 (tải về chơi offline).', 'Rà soát nội dung game loại bỏ yếu tố xuyên tạc lịch sử, bạo lực cực đoan, bản đồ sai lệch chủ quyền hoặc cơ chế giống cờ bạc/đổi thưởng.') },
    @{ Step = 'Xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử'; Actions = @('Đối với G1: Xin Giấy phép cung cấp dịch vụ trò chơi điện tử G1 trên mạng (thẩm định kỹ thuật và nhân sự).', 'Đối với G2, G3, G4: Xin Giấy chứng nhận đăng ký cung cấp dịch vụ trò chơi điện tử G2, G3, G4.') },
    @{ Step = 'Xin Quyết định phê duyệt nội dung kịch bản (G1) hoặc Thông báo phát hành (G2/G3/G4)'; Actions = @('Chuẩn bị bản mô tả kịch bản chi tiết, ảnh chụp màn hình, video gameplay và bản cam kết tuân thủ gửi Cục PTTH&TTĐT.', 'Với G1: Chờ Quyết định phê duyệt nội dung, kịch bản từng trò chơi; với G2/G3/G4: Nộp hồ sơ thông báo phát hành và nhận Giấy xác nhận.') },
    @{ Step = 'Tích hợp kỹ thuật bắt buộc trong game trước khi mở server'; Actions = @('Cài đặt hệ thống kiểm soát thời gian chơi cho người dưới 18 tuổi, hiển thị khuyến cáo Chơi quá 180 phút một ngày sẽ ảnh hưởng xấu đến sức khỏe.', 'Gắn nhãn phân loại độ tuổi (00+, 12+, 16+, 18+) và số Quyết định/Giấy xác nhận ở màn hình khởi động và trên App Store/Google Play.') },
    @{ Step = 'Công bố phát hành và báo cáo định kỳ'; Actions = @('Đưa game lên store chính thức kèm thông tin giấy phép để tránh bị Apple/Google gỡ app tại thị trường Việt Nam.', 'Thực hiện báo cáo hoạt động phát hành game định kỳ 6 tháng/lần và hằng năm theo quy định.') }
)
$Rules = @(
    'Quy tắc phân loại G1: Chỉ cần có tương tác giữa người chơi với nhau (PvP, bang hội, chat thế giới, đấu hạng trực tiếp) qua server -> Bắt buộc quy trình G1.',
    'Giới hạn giờ chơi dưới 18 tuổi: Tối đa 60 phút/ngày cho mỗi game và tổng không quá 180 phút/ngày cho tất cả game của nhà phát hành.',
    'Quy tắc Store: Mọi game phát hành tại Việt Nam trên App Store/Google Play bắt buộc phải khai báo số Quyết định G1 hoặc Giấy xác nhận G2/G3/G4.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thủ tục cấp phép và thông báo phát hành trò chơi điện tử G1, G2, G3, G4'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
