Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50AF606A69A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 13:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SdWnscpl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lN0z2VNu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92BBA607A0;
	Thu, 31 Dec 2026 13:05:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KSmBnyQDSYFF; Thu, 31 Dec 2026 13:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2E2416076B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798722333;
	b=KioNRgb5QZWwdpWkXomjJwKp7U8sLHqxnuK1u2aDdnbs+TcluxBSRyWUBVv8/WAm9aYq
	 6koq3BAj2rD8Q0C1CM9Ee2XHpwGe65SzIvL0tpAGi8/rWf8CnAtelFoEnms0KZ7KYlIO1
	 hMT0BMMhAHxQC2A5Mi3LPJ6MrRMUgOJqJurYzAe1tAxevmkzbWozy/5fehBZirB2VPcXz
	 LUX3buzuQvFIJF3tl068eApupJndb3Fy7P6wzE4MC9Q/K6jUSeZp7MCKn2URBtrhktLpr
	 JO6IZTJBshZZDMxD1EINTE2L7VtJ8bLxMEFVZPx5RUDkpVF0t6EAMqsFCCsd9ZAVHqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
	b=aMyLzsMu4ZVkohIdFr3ZgufAHz8HkVhJFW7W7x/ylLJGTPf/J3kmkDD5KkI7v1qAoRvp
	 J7ugpnWBOipUOPA7YJd6cAKRLu9jh9VHeV9GIjn1QliJntmCk8sPWqIfiUDH1xDtjS/ml
	 7xnGgasBvYEt+pW0SbGxaNQfroPRsiU98lbV86ab/s/vGS2v4vu7RcF+B3AKsj3JDIKwy
	 bv573rk8o+a2HNT/KnIo3r/gO7IkZ6UMTla5PfK1/R+sIiAedk3+5kt4weLGRToea7Pao
	 vCUG/+UZFYIMUnnjlmexKqW5byPsTLIneAtPbcEk4fOWdVPY9zkeUY24D938jTEp7Ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798722333;
	bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SdWnscpljllZCTeX386EysEQ15Aw3KIsq9Str+1smlfQNz6uk7VPls9pS4lEmkYME
	 a/H0IuPKtL1+5CIqx3PlzyXFBsS2EpeI2uO5SSRZ7GNmDqa2TvIgh8NQsLdaitI/vA
	 xdpuadJ+c1+inNgoVTZJ8wZSpyRJV6iPIo33eeOadYDUq549TanFoNh+8CinXXyEIf
	 VJjp57pkZGkHYZ8i3PMYe+Wt5wf5P+BNden8yuPuJglF79hCSqXsl6QpAp8fmv+CY5
	 KHq4qDQXBCZu7hIXf3tvsev6IO0KQDJlfVcOa1POug0KDYC+HEAKxVhV9OmLMingXv
	 KaMTJuOCg9OLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E2416076B;
	Thu, 31 Dec 2026 13:05:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 501302F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 13:05:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 416A880BA6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 13:05:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VfP7ncdP372L for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 13:05:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4143A8083D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=lN0z2VNu
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4143A8083D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 13:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798722332; x=1830258332;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
 b=lN0z2VNuGe5yFSqWTfF4IHtFThelbHeueQm4lvo1VB7MEtZoKuj58ykm
 gZmaTMz/qZSCtEKyKmEwBKM/Lrpd0oyhSSKmvuUgzq0TI1QKM08GeVSxm
 6KlaBwKMjT1kzCZb2ivvtgO9gjnBh8Tq0K2q5FVv1SZ5400V7jwf2TFmI
 bAk7+/3na1Jv3YrLy8dsH0Ghpqv0vL7uSpsx0H6KF2WEB29MeM5GCbwrb
 PP59XprLrFpcNCi3uxg+g+vq1uxMAYaq/KFu82tB3JTlpLIDQbd7A7W59
 xzVzykYbpdokcDOHAR33dAtn6lu7MrX/4Ld9pYbNu7RGb4Ykp3h04202e Q==;
X-CSE-ConnectionGUID: V+ikbl5XTx2CzGU43C9drw==
X-CSE-MsgGUID: l06AEv8+RdmiH9848TOlxw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7648703"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7648703"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:54:36 -0800
X-CSE-ConnectionGUID: uIFYhWmkRp+30U96gcLyqA==
X-CSE-MsgGUID: FNDhNSg5TF2Bsu1XGpg2+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20942217"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:54:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:54:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:54:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.5) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:54:34 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by LV2PR11MB078058.namprd11.prod.outlook.com (2603:10b6:408:423::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 12:54:26 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:54:26 +0000
Message-ID: <91966141-1ead-4ec4-b7ce-31ba52998981@intel.com>
Date: Thu, 31 Dec 2026 14:54:19 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: close and reattach the netdev when
 e1000e_pm_thaw() fails
To: Linkui Xiao <xiaolinkui@126.com>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, Linkui Xiao <xiaolinkui@kylinos.cn>,
 <stable@vger.kernel.org>
References: <20261028093117.2313438-1-xiaolinkui@126.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261028093117.2313438-1-xiaolinkui@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0025.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::20) To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|LV2PR11MB078058:EE_
X-MS-Office365-Filtering-Correlation-Id: 649a9fda-c6e6-449a-b255-08df673d3323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 1HNout6/774NMyAO8YEKfigONJ6ot43yDXZsOOgbLSacQBx7ugH9blAM2fmFfyWyLrzgbFWq0M1tnYS+lUEpSA4koWPoQe2Ivx4DzMqXoYE5CHkHMw+0gxflefJHUG67saGUGlnwFUgu+YWKGxOnnf4U4WMTMUmdnTLL7XvV89TWA0kBPpKYJzzDqk5z2nCYj2CrCcpvSAC8FGwgBY992zTiFb3YyXBJ5GwmiRL8Q0e7z1Tdr4ufqwmR3CfnFWEWzOs8rz97whKbf4axu09Vrjhr609jA9FxvyEimCkbyjApTVJN+PlmexWXSsnYQl/iopCDjxtR5eoj31nSv6S0k1fCw1kBtAdZou9hzjlTW6nPDOyXylvxFyXBA9aphBInMDNe4hTrQ8G6DPFdVe5vbndEHydyP8MZ9s6vfBqQmzYub3FzTKGfloRPnsQ0DT7Uff1HQnpj1ghcXsxKesf9C4+iKK+2OW6Z4KVEzWJ5y8tbMIfbSxEcAH/gylgq8kULwv/0nsXbHBohgykwn1nBPw53JodM5MAamlUGbkuQEXauUvIotHBkEGq4R5bztKXb2EDUqDupZ3pVt2sOS9G+jIhTu8MUvzbQS7ADChtRhqyl5fqRs4PNnT1hjgOxAvYkATKEjT2FW7WPLARWGtNBtiayION6Syb61wrDBklMi2U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUYyaXVET2ZIczFTblp1TkN4YzZicXhlZFNkUjhPT1BVcjBHdUhDRmt4S2lw?=
 =?utf-8?B?WVU0d0o0TEZJQXdYMFUzU3NRVktWYW1TWlRKc0RnR1VpQlQvQm1EdVp0OUZU?=
 =?utf-8?B?VHFzYUJZcHRoZVdNUVJQQjVHMk5LZGxwS2hYSGgzdkVNeFNENlJtRng0dk9Q?=
 =?utf-8?B?TXFtZmM4akkzZGF0MUxlZ1JmekNVMEQrZGVqUmdGOGVXaERGZWJuQjVQc3Jo?=
 =?utf-8?B?Q1Z1YjNxL2EzT3VlZDA3L3YySUFpeEFyY2RINU9ocjMxNVZIZGNya09BVkx2?=
 =?utf-8?B?OHlwdGg1QzErU3pEU2xlVVFPa2pOMTlreHdmakNwWW91dGpPMG9oYzJOOVlp?=
 =?utf-8?B?L3Iwam9tRmFNVUFRaGVWMnhWQ2I2c0JKbmxuTzNrUEM5SkZUdFlUMEZnQ0ty?=
 =?utf-8?B?NmFITndEQUh3R25BVzFVRGZVRGxoZmxsM1Fra3RBWFRJZmxhdDJ1WUVSNUNt?=
 =?utf-8?B?cyt0STFWVjRPdzQvRmpIcnF5aE9SWk93bmd5S1ZZTjd5cDRVMExKS0N2NTJQ?=
 =?utf-8?B?eG53Y1BEWUJXWkxpODBqMS9oWnhBSEYvS2lDc1Y1dkFwS2dsZUY3WXBSR2c2?=
 =?utf-8?B?Ukl0NGs1bTA3VllNaXE2Mml4dHdaWWJVVzlCMVZhd1gyV1FtcldmYUQyQXBB?=
 =?utf-8?B?VndjSzJHUEdzWTloZWJmSFdDd0pDNk95eVhwb2xqM3JMV1huYnhYV2dpdjBK?=
 =?utf-8?B?aVRkcWFUUzExYUZRd2pidVluVnNvMXZvNXFHK1VybVdoSEtZZXJESUlKVEJG?=
 =?utf-8?B?RVgzK29pSFlaZFg3TjZ5VFE3ZDJKUXlGRE9Tdlg1amgzdlFHTm5ZcHUxVGxC?=
 =?utf-8?B?TUVMY1ovekVxbEhMcVc5aGRoa0ZkY3lWVHhZVmNEcndJMUZvV2ZpcERmN09N?=
 =?utf-8?B?Yi9IZzZ4dEZ3RG1FcFRzbnJncStVRVI4QkN1RHNtN243dWtNRFdrc2Z0WlNY?=
 =?utf-8?B?UlpsMFJGSFpqR2FYcmFqWXVWWkREWS9sZ05NaG1uYnpndWppdy9rQWRETFlE?=
 =?utf-8?B?eThzSHA1dmZxaUJTQmpHdUxrY3k5aXZtQmtHbDZsVUIxUmd5NTV4SWpzUDBJ?=
 =?utf-8?B?L2tNSUlxSk1qdmFnOHNmMVR0YlVlRWVCVisrUUFaTlBCcmlzK3ZUNy9DTGpj?=
 =?utf-8?B?Z2ViZ2RnWmZ0UCs0U1RZTU5reWpHbHZhR1F3QzNQeVR5cURaZ0ZDd3BrN2ZO?=
 =?utf-8?B?ZEQ3enNqWUgwSE1IMlFsclF2aXMzMmlLV05va24rZWNFSCs0OGNlbzZhSDlq?=
 =?utf-8?B?NU1xSGdheTQ1VjlIUk5QOTJSck1TcGZrN1R3S0RHbysxcDJGTGtvWWxGQ0sx?=
 =?utf-8?B?MEN2QlV3SldYTEl4NFlIeDNOZ0ZxUktENjMxaTZZY0FrY2Z0bUo1NC9TZWRE?=
 =?utf-8?B?ckRXUVcySW9lam1NV3laeHBSNnVqQjhLRlFwM0dwbFB1K3dySm5rOEkvWmtK?=
 =?utf-8?B?Tzk1Sy9xdGgwcjVrNklOYnl5cHJ0ZUFwWDczdFRxMkkxUzBLWlNmVjZiSUIz?=
 =?utf-8?B?eDNvUHFRbkNkdUxGOExLd05TV09kb0hvZDEvNlc1UW9nNWx0TFRWK0VnWXYx?=
 =?utf-8?B?cll4QitaeUJnTkF1OFExNjNkbEVkUENzMUU1M3RhS1NSUkk3c1VuWElBRFc1?=
 =?utf-8?B?S2FTcFRBTnlrdWhreDZUK29IZFlBK3pPd0VIZUZibGt1bXA3Yktqck10STV2?=
 =?utf-8?B?SUMwYmtYNy9wU2FQSUlteFIwYzZRcE4wd0RaRElzSldMUFA1b096SlFPcm05?=
 =?utf-8?B?cXpjL291ZTBJVVhqYkM2ZWUyelBCRm5uN29zOG1VMndzT2J2Vjdwd2NzTGpq?=
 =?utf-8?B?YVM1eDEydFRGR2Q2YzMyRmc5MzhkbTE3eThSSkFWZTl4TGprWngzUGZ1ck5W?=
 =?utf-8?B?VndaYklSQVRadVBwSkVBeXJDVGk3b1BlellCYkh5Wnl5V0dtVFdSSFZTZndh?=
 =?utf-8?B?WnVqUTRRS21idDduZ1JydU5Pb3ZrbmR0N1Z0bTJOcmxCTDVTQUY4MUVIWHI2?=
 =?utf-8?B?eEpXN08waTJWRVJVNzJpM0FRa0xFZHZWSlgyNUx5NWhxVHF2YmRLR1FmZmEv?=
 =?utf-8?B?MDRONFJmT3R0VWI3TW1iVTBYNko1bXBPamd1cWpWUGs1cWJWQmE5YUYyN3VG?=
 =?utf-8?B?SUl0bWVQWk1nWGcvNmxrZjYvWWgrdC82bkhwbkdiZmorLzdna2NJVUJMbHZu?=
 =?utf-8?B?L0NBMWNkbko1UWNncmxkcVc2RWk1c3U3UGxHNGk5REtkL3g4aGlIVEIvKzZx?=
 =?utf-8?B?dUs1SFZnUWdYbDlNV1N2QXcwaHJWazhJTWdUT0Jwd3c0MTdIR29wNWtnanhX?=
 =?utf-8?B?bkxyaTN5NjV1ZG84d3h1ZGRweTd2RFo2eUZiK29OeUVRVnpaUE5aQT09?=
X-Exchange-RoutingPolicyChecked: pVYoFHP0mTtFOyrl2cZSeKVizzUqICom6gRBCG9/6E4aMBlytBcjwJI/SGDSTwdTGqFm69johZZA5wP0Ex2THhS4XRoVDGn4V5Vyd+qjU04J11tt9G0f68xzPc9ZrdTXwe7xN01CNUZ9S2EfIjXjYjOhl/NSWyNS8wwJBp6ON1CNTx679eYQLXjg0PQDp9beOjY1SmNJc+MJtvnC7W56JSMb/SUIS5moW2oX4cNK3joqckkRSpjUbTsfVgMk5PmxGhnQvBECuJC1sdtppYZTbJ7HQK9dGrtFYYzw/9kjkkRuZkfxBsLY52NtJ+opT11FF88oi1UR54Woe6OArmPB+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 649a9fda-c6e6-449a-b255-08df673d3323
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:54:26.0935 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rp0IDGet4nX4IcL7VBUGOWFYCT5Mos7f0LRU3jUtLHOJU6bvklK1ouxb1Ilbd8BQfYwr/ZFJcgP//GjnO10jkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB078058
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 28/10/2026 11:31, Linkui Xiao wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> e1000e_pm_thaw() re-requests the interrupts that e1000e_pm_freeze()
> released and jumps to the err_irq label when e1000_request_irq()
> fails, which skips netif_device_attach(). The netdev is therefore left
> detached while the interface is still IFF_UP: e1000e_down() stopped
> the transmit queue and no interrupt is registered, but __dev_open()
> refuses to open a netdev that is not present, so the interface can be
> brought down and never up again. e1000e_pm_freeze() keeps it in that
> state as well, since it only tears the interface down when the device
> was present.
> 
> Attaching the netdev unconditionally is not enough. The driver uses
> netif_device_present() as the marker for "the interrupts are
> registered" - both e1000e_pm_freeze() and e1000e_close() rely on it to
> decide whether e1000_free_irq() has to be called - so attaching an
> interface whose e1000_request_irq() failed would make the next
> teardown call free_irq() on a line that has no handler of ours
> registered and trip the "Trying to free already-free IRQ" warning.
> 
> Close the interface while the netdev is still detached instead, so
> that e1000e_close() skips the hardware and interrupt teardown, and
> attach the netdev right afterwards. The interface is then in a
> consistent state: the rings are released, NAPI is disabled, no
> interrupt is registered and user space can bring it up again, which
> requests the interrupts from e1000e_open().
> 
> Fixes: 2800209994f8 ("e1000e: Refactor PM flows")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
