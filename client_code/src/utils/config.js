const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '陪玩用户管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'陪玩用户',
							url:'/index/peiwanyonghuList'
						},
					]
				},
				{
					name: '游戏列表管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'游戏列表',
							url:'/index/youxiliebiaoList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "基于node.js和vue的游戏点单陪玩系统"
        } 
    }
}
export default config
