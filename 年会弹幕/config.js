/**
 * 年会弹幕统一配置文件
 * 使用前只需修改下面标了「★必改」的两行（见 部署步骤.md）
 * 没填之前打开网页会自动进入「本地演示模式」，可以直接预览效果。
 */
window.DANMAKU_CONFIG = {
  // ★必改 1：Supabase 项目地址（类似 https://xxxxxxxx.supabase.co）
  SUPABASE_URL: 'https://xajkaxcckfiuzqcvaoay.supabase.co',

  // ★必改 2：Supabase 公开密钥（anon public key / publishable key）
  SUPABASE_ANON_KEY: 'sb_publishable_cmpM8ZgTnrQGMJ2M94_lrA_02-d-lAs',

  // 大屏顶部显示的年会标题（想改标题直接改引号里的字）
  EVENT_TITLE: '2026 年度盛典',

  // 大屏标题下方副标题
  EVENT_SUBTITLE: '扫码发送实时祝福 · 欢聚一堂共迎新年',

  // 手机端单条弹幕最多字数
  MAX_LENGTH: 30,

  // 发送一条后等待几秒才能再发（防止手滑连点刷屏）
  COOLDOWN_SECONDS: 3,

  // 应急清屏简单口令（防止别人误点清屏，默认 2026，可自己改）
  CLEAR_PIN: '2026',

  // 手机发送页地址：留空则自动根据大屏地址拼接同目录的 send.html
  // 如果二维码扫不开，可以在这里手动填入完整的 https://.../send.html
  SEND_URL: ''
};
