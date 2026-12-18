#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="090"
SKILL_SLUG="dgt-online-game-g1-g234-compliance"
REPO_URL="https://github.com/vbc-official/dgt-online-game-g1-g234-compliance.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Tài liệu thiết kế game (GDD)" "Mô tả cơ chế tương tác (PvP/PvE, chat, giao dịch vật phẩm), cốt truyện, hình ảnh nhân vật và bản đồ trong game."
  printf '  - %s: %s\n' "Hồ sơ bản quyền game" "Giấy chứng nhận đăng ký quyền tác giả hoặc Hợp đồng ủy quyền/li-xăng phát hành tại Việt Nam từ studio nước ngoài."
  printf '  - %s: %s\n' "Hạ tầng kỹ thuật & thanh toán" "Phương án đặt máy chủ tại Việt Nam, hệ thống xác thực SĐT, đếm giờ chơi trẻ em và kết nối cổng thanh toán hợp pháp."
  printf '  - %s: %s\n' "Thông tin doanh nghiệp phát hành" "ĐKKD có ngành nghề cung cấp dịch vụ trò chơi điện tử trên mạng, nhân sự quản trị và phương án kỹ thuật."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân loại nhóm game (G1/G2/G3/G4) và báo cáo rà soát nội dung nhạy cảm trong game."
  printf '%s\n' "2. [ ] Hồ sơ xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử theo NĐ 147/2024/NĐ-CP."
  printf '%s\n' "3. [ ] Hồ sơ phê duyệt kịch bản game G1 hoặc Thông báo phát hành game G2/G3/G4 kèm video/ảnh gameplay."
  printf '%s\n' "4. [ ] Checklist tích hợp kỹ thuật trong game (xác thực SĐT, đếm giờ chơi <18 tuổi, nhãn độ tuổi, khuyến cáo sức khỏe)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
