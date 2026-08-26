#' 小额现金数据同步任务生成生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' cnBankjournalUI()
cnBankjournalUI <- function(tabTitle ='BYD小额现金同步',
                            colTitles =c('操作区域','操作区域','显示区域'),
                            widthRates =c(6,6,12),
                            func_left = cnBankjournalUI_left,
                            func_right =cnBankjournalUI_right,
                            func_bottom = cnBankjournalUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' cnBankjournalUI_left()
cnBankjournalUI_left <- function() {


  res <- tagList(


    tsui::uiTemplate(templateName = 'BYD小额现金上传模板'),
    tsui::mdl_file(id = 'text_cnBankjournal_upload',label ='上传文件' ),


    shiny::actionButton(inputId = 'btn_cnBankjournal_upload',label = '上传文件')



  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' cnBankjournalUI_bottom()
cnBankjournalUI_right <- function() {
  res <- tagList(

    # tsui::mdl_dateRange(id ='text_cnBankjournal_daterange',label = '过账日期' ),

    tsui::mdl_text2(id ='text_cnBankjournal_FPettyCashNumber',label = '小额现金编号' ),

    shiny::actionButton(inputId = 'btn_cnBankjournal_view',label = '按编号查询'),

    tsui::mdl_download_button(id = 'dl_cnBankjournal',label = '下载查询记录到EXCEL'),


  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' cnBankjournalUI_bottom()
cnBankjournalUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'cnBankjournal_resultView',label ='结果显示' ))

  )
  return(res)

}
