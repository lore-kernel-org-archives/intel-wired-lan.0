Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D57606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 23:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pzp0uDF/;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lto9k+qf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1B1840D11;
	Fri, 18 Dec 2026 23:53:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HfyUpy47vw_e; Fri, 18 Dec 2026 23:53:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2DA340D2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638032;
	b=KwaUWOgwecke6IiXMragswKd1+ARFrOQAIUgQyM/MBXJlB32eU17aizHN0XzbU2vvWs+
	 j3hJ+ZnN4olP1KOYSWn42O5WoomNkQqJAAHo5J8691WsjDSBZdpkyNqXYKog3yhwYhODj
	 P7RXmCCE+cjZXd0gd2UJ+oOlMOodlhtcyY4l2u1kc1EDnIWDqlLsTeoGvyDFLOqBSoDvs
	 oKArJrGRekhHuWsFxxj6iLFKd+1ZcU4drfch72lorujpoGt1WokMC3bmer75je41QjzQZ
	 q5qN/p6JcarEYj9a3nKr3fckL3xwJE9qz6xAwy9jKmPcC64hPvNGuWFnBMj4l1A1jQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:From:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
	b=D6D37NWIp9rPr6NslZR8QuNbVYQWUKZYle1sb4zTH1B8HGQVSraQTG+5aRKiDlusN7af
	 h07xohGJlF/esIjfKd8LLcsyn2AkuOXadXMGf8xwsM25wY77R4xN+vwC40ZyrmdERFFCl
	 z2Bmx44RGZ78AyFPEkUlf83cpqPOAXh3GxAG5YRNySb46c6v7kdi4E59Eg5n0GHOWoXft
	 jHweX8vYVrA2mARtVkH0XG+/6qn+/ZiiLdb5dFHJvZqw1fN9qFdJcEN9G1Hv6dpFsHohP
	 tFsNDxc4CqZFgaDyitv1SjX6sGTmz550Xd3N83IRjiYe6Jh7tUnpSpLxqX92BF9VUnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797638032;
	bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
	h=Date:Subject:From:To:CC:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pzp0uDF/gaLPUKI+6j/9ox4lLvZOrx32t36R/h5Uhi0BAsfinal7Sj+C7ASOia676
	 oKLCsDvIhkEUhr8tTWZHvDKSvw3I9dmRJMcGMuw2k1im4jYKZM36gK0M46GSzGP7GX
	 4DpI+HrjnluTvo8/OvyEofrWW600+EKrtX4b5PCdTBeWpvPVekGuUXa/oF+q5NLHZc
	 PQvGkomEVOy+SB2RN8tj23FG/C0OS1K3HYf0bk9oNdJbnazsdfxhqU3xlZFHXEe/hy
	 OPGOsLxjBOHmxJHBJpCYbXmrXAHEQA0BN/T+dPKk2Twc8krpiQK/IYuAglu/VyKCGU
	 moBXADaYhTh3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2DA340D2D;
	Fri, 18 Dec 2026 23:53:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FFCDF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:53:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 528ED6100E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:53:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdM7gtgkJyzp for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 23:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46FE461003
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Lto9k+qf
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 46FE461003
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797638030; x=1829174030;
 h=message-id:date:subject:from:to:cc:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
 b=Lto9k+qfBXBiDIZaA6hKohdoVrrYkPBTWROANBeAhNHr70EmV0g4PCDw
 sE/rlfU25ifQgPd77kNL6P9OvXSO9px3MgJJ8kB1OYOvhVijTC8elRArU
 di4UCM154KzZSKjM91awTwmux/NPzN9JvqIHGHUgRbn3Yinj6HD4fWFic
 L7pkbwmzaFS+txwC8G/kl4Wo9+u4YSpvdQfpiBN/xNgS8S95wJ52496ou
 DRegGBO/AyaA2VtnuMZKUkQdkiWaOmK1euhQG3080Wmb0F4rj4Q8SOpel
 gV7IhU/gunOdmh2bYfMmtjscAfJaPw6joZ45JWKGVD920+bLBLGPtzmgW w==;
X-CSE-ConnectionGUID: HyJRlg4UQeGWXyVnQHQGHg==
X-CSE-MsgGUID: stjihwR7Q2u+BbBLpgo5Og==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6786668"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6786668"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:53:48 -0800
X-CSE-ConnectionGUID: 4cUO6qZdRIKL/9V25Ofdcw==
X-CSE-MsgGUID: UB7B6+PSQTu8jgeEXFXHJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18319624"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:53:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:53:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:53:47 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:53:46 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MW3PR11MB4553.namprd11.prod.outlook.com (2603:10b6:303:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 23:52:07 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:52:07 +0000
Message-ID: <a24300e8-751a-4157-bee1-8f9bf2f88b70@intel.com>
Date: Fri, 18 Dec 2026 15:52:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000: always cancel the reset task in
 e1000_remove()
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Joseph Telaak <joseph@telaak.dev>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Joe Damato <joe@dama.to>, Jacob Keller
 <jacob.e.keller@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
References: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
 <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Content-Language: en-US
In-Reply-To: <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0232.namprd04.prod.outlook.com
 (2603:10b6:303:87::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MW3PR11MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: b8a1fb45-ac6e-4b6d-456c-08df5d61ec68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|376014|23010399003|366016|10067099003|261026121527099003|921020|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: jJsjxd9VMT6/C4PZRBoTopWYZrjQ/riQRki89RCPalOxdpNRyw6sv0upAWoNx3G3oJwkzUI/pa6O6CLcHdG1ThUovB1MkXod4ZBaYi4eJ0ePJLvpLwNQPMzPGntnds6ZJBJeSlrzOJVNC0w1izDHYbBuHpyvcpNAtyatnz+pnbYHxylO0ZmFnkNPH2V5XUhXrzD19vOO3YDyyxPssGT08UuidmxBCRi/gEKt/IYR1OQenKTXK07riEoqOwfzkIPCJHecPXwv22B3d9uyzdAfgchGb6RIh1KqWImgU1bSPAlSOzuLzjIb00k5BRAc1Rzx/CnynlAy5yyTLu8/fI28YOD4XEjWVSPqQQnTLHr50W7YKz+h2B8aNUkxbV9Gzm41AhIZab4NuRNH2DTHP0c+EDvx4etOPI4fLPksnuhsGRt80NTOjciNqLxxYBdGE1OaFuNaERHYkUSwrdlFouL3MP5b1A+PhEQ6ivv7b5HhgsxD2suKnSQCgCiWSxKDZKfJSB0hbxXPh9h2YIXU2m8qfhnq6yM2Tbew5Eb28sdD5aKtpwFTZ3Yv3T3TgpbQhMPeKAcx+ajTENv62QeuW3aGQf/1mMDvC6U92ytYVWV9dhpEYbCPyMs/XWZfJRbewLrnkuOt9v1E/MVgVFCjkUSYhk+AlYr3IazbqwvXiaI3InaVAacien3pd9QQPl+HAppV7NVukM095XuPdpTfkoN38Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(10067099003)(261026121527099003)(921020)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0pEQlRXTWZIb3pHcGp1U0FNZVBxbEFhalJUU2pCVlNwMkMwNUxTRExDOHp0?=
 =?utf-8?B?ZWEvSTYxaW1zek16d2dWLzRmV2R4SFE2MHdPTWpjdWcxMUZNdUxhRVJ0Mm1r?=
 =?utf-8?B?YVlkUk9KR3hHV1ZkSVlQWHoxWXBqcWFoV3BSSGFHUStFLzdFRHRBcjFqbm1F?=
 =?utf-8?B?cWZOWTgrSGhWUzRVWDREcDR1Njd2ZnMwdDNyQkdkTnNydTNEQWNTendCaWRO?=
 =?utf-8?B?RjhLN2YwM2NraCtMb2c3OXF4UVFrcjBuWXZJZ0h1b081cUJXVmdLdjhManVo?=
 =?utf-8?B?Vmd5ZnJsRUljMWpqcHlNUnVoVWpYUnJ6ZTY4RHl5YWszT3ZnM1o1Q0dTUTM4?=
 =?utf-8?B?d2JxVmtWYWxZZ0FhSjQvdi9Ub0szVWpMWDFaaFN0ZEZhV1BkdGtKelpaSVcr?=
 =?utf-8?B?S2dOcHZWN3lFOXZtKzM2UThXL2kvTVduazlOU3JTdjF3Zk1oaG5qTEdxaGdW?=
 =?utf-8?B?RUFjbEs5cVhsK2FSWGxLay90NUVKN2cvT2FBRWEwWG1RT2YrU1pRMUtuKzhn?=
 =?utf-8?B?WGxQaHk2OEMxS1AreTJqaWNqOXF0MjJHMEJkeGxudWtpaUQ3eTkzYktybUdP?=
 =?utf-8?B?ZWw1VXY4MjFiYnJCYlh5R2lLcElJRUkyU0ZBM1VKWDZoRlBNRUtNa2ZSSDFU?=
 =?utf-8?B?R0RlQ1pUN3pKKzB0aUVxcngrbHZaUmlzOEkvNjVpRW9ManlrWUU1WTBCdFVk?=
 =?utf-8?B?TytydW5uTTJRWm1CcGlJUXVrVi9jR1BiRmVnM1Yxc1NRSHhpRWlKUnhEUW1E?=
 =?utf-8?B?VEtLQi9jem5hc1gxdGhJb0JRSXpOYmtSUDUyaU1VbEkzZS9rR2JqVHAvSkVX?=
 =?utf-8?B?N2Q1ZExYNW9RYU5sMUpEbFJDNUpIZUp1UlBiQTZNQ1l5TXI3S2RUSUNPeXFa?=
 =?utf-8?B?OE5iWkFoeFJMRTBCUU5TVTd5bUx3dUJtb3NhWjZMOGhEbWFxSWFkRHN1cWY2?=
 =?utf-8?B?K0xab1MvZFZWQytMNE00YUZScGNHVEk0UlFDTXR0WUcwajNTZ2RNOExySWZh?=
 =?utf-8?B?ZStmU1ZJU25udlZNZ2pIZ3FOcmFYQU9meFYrZEFieWZtTUU1dktHZGRVYUx2?=
 =?utf-8?B?WFUyWkpxT0dLUnVBK2tJTHBwZCt4Yk5PMmc2U2JETWNsZW1jTlFKSjc1T3NB?=
 =?utf-8?B?RnVyVlhlVGZibENpUy9mNFVBMEc2OVZNNGd2K3lEbmpmYVliOU0wdVdPOEZK?=
 =?utf-8?B?dENyalJWWGwrRVdDeEFKcXN1MzgyZ2JnUWJiQnFkTFFFMGlWNUhiZDBnUkda?=
 =?utf-8?B?cURZNjllaldVRnRTNldyVEY2ZVRnbGVwaE1iK0I4UHFZNUdaamFRWVlZajlo?=
 =?utf-8?B?QndzUG5SYlJiNUhvQ1N3Q1FOOHF3SWVMckQ3MTFRN1dlOFpzUlFla3ZVNjlD?=
 =?utf-8?B?aEREMDRFRzVHeFpLZGREdlNTZFJTNitSSitVR1RQWlBYZWxBckJFdktwVTAx?=
 =?utf-8?B?YkZGRXh2cVAyV3puRHltdklaZlZGWWp1RzZaVUNoTkJMNW0ybFN5cEN4bGJJ?=
 =?utf-8?B?QVArRWZzcjVqU0puUmI4OGFkSitmN1VVcFRFeG1hODBxd09ONlhQYTlwTlNJ?=
 =?utf-8?B?STlNQ2ZLaDMvbTBya3JIMmZrakxjTm5xWDI1bC83Nm5VK0taME9paENEMEt3?=
 =?utf-8?B?b2pKcnNUeFFNc0dSU0t6TC9KRjZBWkJJaVVsTXk2VzRiaXltQndxM1JFMjZ2?=
 =?utf-8?B?K1lBb0ZFS09CWUoyWWlmOXVoLzg0M1JKN0hrS0UzODExdFdmK0VUZ0d2RjdP?=
 =?utf-8?B?dWJuZ29OZ3I0TElnNXA0SmxiRkZ0OWhicU4zZml4R0tmc0lkc3ltb21CbVhl?=
 =?utf-8?B?aWJpWFFMaGJMQVE5S3ZiZnM1TUd4MEdIL3VSS0NuRFNtSXZTWkIvV1RaemYw?=
 =?utf-8?B?UWhTYVd3U21Da0t1VXB4SkNscTEyREpOZ2djMXFGUXMyWDFmdkVBQnVtOUV0?=
 =?utf-8?B?Um92NFkwazcwRXJ6eUtHKzdVUHZJa2JWazMzaG9TU21vNVZrN3VqZXY3QnR6?=
 =?utf-8?B?K2RVTm1za2NKdklWK0pPZHBlSGw4d2loakhiUitBL04wc2hrNTlzNHRheCtX?=
 =?utf-8?B?NEVUbkVOM0NsaDNCMEhwN25XcllHSlcrb250OUhDbWtFb3I0NGVGRjM4REVT?=
 =?utf-8?B?TFdXcW8zNkt5V3Q2RlFHVFZwRTBBbHcxb2paZHF0dnpkN1JJSzFINDBQOVJV?=
 =?utf-8?B?eGZ1VStOUGpTdEtTV1A0QTN6eGJJeGRaT2xQWVhOOXRCUTZBc3QzcGt6Yk84?=
 =?utf-8?B?eXNkODY4UnNtL0k3UnZ0Q0hTWUNDMXVwYWtPQVdaaEMvbEtXcndRQXZwVit2?=
 =?utf-8?B?Wm1WNnNvb0FyTWZ6bkxvOWR1K1k1d2tpUlorZzJwOEtSQkZOK2E0QT09?=
X-Exchange-RoutingPolicyChecked: EwzGIdPbrfPz+HElshZ4+8qaiYLlQs9cyPESy+6Op57vN/ul3aXaZYbuPTy0sLtMB56Y5rrPvgQ7TDZR3mv3E5mf3JN2NbqFf67VyLeSwL7tQM982JgobTJyjRZRW1ZiYXzLijFE0WONDve3jK3dZ6rvjtXbyK31PQC/6syjU4MA+m3GpThqzaJUTkTa/yFAuEOpXsJwWLwgzmZGuvXQ6yr09Av1OhGmCbK1pFWqEQfWEHKucLqC2lLZi/f8cOvE7IEk+EASpA0RPY9Wk5jZBrU5LjPTpqnqRvTFT97GB5+AJsQHwmgs1tAYyakEQ+lcCIFxEatJh3vfmLy92CmK1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b8a1fb45-ac6e-4b6d-456c-08df5d61ec68
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:52:07.3525 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6PILpMy1zpU7ULqcvTIif3ARAZTZXb7Y1mr+XKEfP5yqPDJdOkrzxL9fcLuBCgGQfjFEV8ebSRhnaYISRr8+Ravj/GoH8CJhccqzaXVPB9I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4553
X-OriginatorOrg: intel.com
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 2:34 PM, Tony Nguyen wrote:
> 
> 
> On 12/2/2026 10:14 PM, Joseph Telaak wrote:
>> e1000_remove() skips cancel_work_sync() on the reset task while
>> __E1000_RESETTING is set. The check was needed when the cancel was in
>> e1000_down_and_stop(), which the reset task reaches through
>> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
>> cancel_work_sync to avoid deadlock") moved the cancel after
>> unregister_netdev() in e1000_remove().
>>
>> Every other path that sets __E1000_RESETTING runs under RTNL on the
>> registered netdev, so after unregister_netdev() only the reset task can
>> hold it. The check therefore skips the cancel while the task holds the
>> bit, and free_netdev() can free the adapter before the task clears it.
>> With __E1000_DOWN already set the task holds the bit only briefly, so
>> this needs the task to be preempted there.
>>
>> e1000_remove() does not hold RTNL there, so cancelling the task, which
>> takes RTNL, cannot deadlock. e1000e also cancels its reset task
>> unconditionally in its remove path.
>>
>> Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
>> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> 
> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

Hi Joseph,

Could you collect the ack and resend targeting net?

Thanks,
Tony


