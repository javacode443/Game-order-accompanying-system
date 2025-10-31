	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import leixing from '@/views/leixing/list'
	import youxiliebiao from '@/views/youxiliebiao/list'
	import yonghu from '@/views/yonghu/list'
	import peiwanyonghu from '@/views/peiwanyonghu/list'
	import config from '@/views/config/list'
	import peiwanyuyuedingdan from '@/views/peiwanyuyuedingdan/list'
	import users from '@/views/users/list'
	import peiwanyonghuRegister from '@/views/peiwanyonghu/register'
	import peiwanyonghuCenter from '@/views/peiwanyonghu/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/peiwanyonghuCenter',
			name: '陪玩用户个人中心',
			component: peiwanyonghuCenter
		}
		,{
			path: '/leixing',
			name: '类型',
			component: leixing
		}
		,{
			path: '/youxiliebiao',
			name: '游戏列表',
			component: youxiliebiao
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/peiwanyonghu',
			name: '陪玩用户',
			component: peiwanyonghu
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/peiwanyuyuedingdan',
			name: '陪玩预约订单',
			component: peiwanyuyuedingdan
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
	{
		path: '/peiwanyonghuRegister',
		name: '陪玩用户注册',
		component: peiwanyonghuRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
