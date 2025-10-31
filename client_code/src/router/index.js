import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import yonghuList from '@/views/pages/yonghu/list'
import yonghuDetail from '@/views/pages/yonghu/formModel'
import yonghuAdd from '@/views/pages/yonghu/formAdd'
import yonghuRegister from '@/views/pages/yonghu/register'
import yonghuCenter from '@/views/pages/yonghu/center'
import peiwanyonghuList from '@/views/pages/peiwanyonghu/list'
import peiwanyonghuDetail from '@/views/pages/peiwanyonghu/formModel'
import peiwanyonghuAdd from '@/views/pages/peiwanyonghu/formAdd'
import leixingList from '@/views/pages/leixing/list'
import leixingDetail from '@/views/pages/leixing/formModel'
import leixingAdd from '@/views/pages/leixing/formAdd'
import youxiliebiaoList from '@/views/pages/youxiliebiao/list'
import youxiliebiaoDetail from '@/views/pages/youxiliebiao/formModel'
import youxiliebiaoAdd from '@/views/pages/youxiliebiao/formAdd'
import peiwanyuyuedingdanList from '@/views/pages/peiwanyuyuedingdan/list'
import peiwanyuyuedingdanDetail from '@/views/pages/peiwanyuyuedingdan/formModel'
import peiwanyuyuedingdanAdd from '@/views/pages/peiwanyuyuedingdan/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'yonghuList',
			component: yonghuList
		}, {
			path: 'yonghuDetail',
			component: yonghuDetail
		}, {
			path: 'yonghuAdd',
			component: yonghuAdd
		}
		, {
			path: 'yonghuCenter',
			component: yonghuCenter
		}
		, {
			path: 'peiwanyonghuList',
			component: peiwanyonghuList
		}, {
			path: 'peiwanyonghuDetail',
			component: peiwanyonghuDetail
		}, {
			path: 'peiwanyonghuAdd',
			component: peiwanyonghuAdd
		}
		, {
			path: 'leixingList',
			component: leixingList
		}, {
			path: 'leixingDetail',
			component: leixingDetail
		}, {
			path: 'leixingAdd',
			component: leixingAdd
		}
		, {
			path: 'youxiliebiaoList',
			component: youxiliebiaoList
		}, {
			path: 'youxiliebiaoDetail',
			component: youxiliebiaoDetail
		}, {
			path: 'youxiliebiaoAdd',
			component: youxiliebiaoAdd
		}
		, {
			path: 'peiwanyuyuedingdanList',
			component: peiwanyuyuedingdanList
		}, {
			path: 'peiwanyuyuedingdanDetail',
			component: peiwanyuyuedingdanDetail
		}, {
			path: 'peiwanyuyuedingdanAdd',
			component: peiwanyuyuedingdanAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/yonghuRegister',
		component: yonghuRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
