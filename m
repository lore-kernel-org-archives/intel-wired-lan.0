Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840C4606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 12:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=F4V5d/8z;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d79Z/9x1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C2976071E;
	Thu, 31 Dec 2026 12:43:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yCs_tOu9x1-2; Thu, 31 Dec 2026 12:43:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9CF3760765
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798721034;
	b=AyIH3ekcNBPQxU/ZY3h4y1Jnppw10ZHYQ4ZXD2Zim2GIm2JyZhJuiwhQQ5/51AV7MVP3
	 mRMynaeF5kt0TSbwO7rgPvFXrIbBcqh8euJSvZF0CPAE0jCLopyTPf1+BIfqU2Ztwt1fl
	 VpclHAXcopgcQ6MdtJcYtqkWrYF4Q81+OfdLkWEDv4lBi9vcHRzirNj95DcQH1cg4mVhf
	 m/oVhhdiNkSCsiJFm5VIKutpCIHj+4oVTo+MughMe8+MyL+iuGTLp0YmFJqkBeys+AT/c
	 zWCi3EimHbX6RMXqD8hJE9yuAqMcb4e9NAj4Z97Gx4PncdI++MpxJPgGOuxfDXgsW8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798721034;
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
	bh=IllIztV7BrsULb/slmWySm5HIiVf+y3dH096p3ZO+dM=;
	b=XFSMoz7OlRv8g/hUxDeKrcPZp4vcxwE3Er2ntTtAjRjOtrUz/IyCcE7lPY11jOIwVt/7
	 s9Uq5dYvWevcIxO1w7Of5muj/r3pEDZajZMzwHpzrBkZ+U5bq4/yDR+Y5ufWbn1bOo1gf
	 m7TcbMaoch8spHYykEVRvUpMF/ZY6d/1Y0u2uwrz8HE4GSgxqTCSsSJHiRDMCfp8LBTuN
	 besyWx18MOycPyq1C6KyUmcM7BPsV/96fEwBliC4vb3Lki0CVrUBm0z1M6Q4zSudTu0t/
	 4ADPfKX1KpDgeVicSPnugCq6gg0wBiRcu9bt7YmTQVYwyYyY1k6vxpp42jPHprKY1SA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798721034;
	bh=IllIztV7BrsULb/slmWySm5HIiVf+y3dH096p3ZO+dM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F4V5d/8zegCS6ishwU7UBIjIxA6XhN0NHJ/gVeTGwJujIftFqY6oAoE0VIwMn+eYr
	 jTElCb8DMFoFdJo0m3EY1h5Da9ysvEc5FTj4zuxgxnPAFdy4YJWoWEJH7pq6tQO6WD
	 dCdDVpyVH6IGca0U/F925eAy8/AmNh4MopH61s3ya8eYcwyYQEwypFnYN9yK06H1F9
	 9iKKJyoBqARPXKygvpiFZsMrDKgmKz03I6l2Ri8viPuT2BLCdb9zjP7b0BGB6vo257
	 EoKY5rtoVOHU1qD+FEZwBhYtUOCkqamBZsCR5OWiWIXGFS+CcpSi8r8mNTZKOlZ8V+
	 4/0fY23MNuq9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CF3760765;
	Thu, 31 Dec 2026 12:43:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 47679106
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 399D8404EF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pec-nvWVNG5K for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 12:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71D28403B3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=d79Z/9x1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71D28403B3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798721032; x=1830257032;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=IllIztV7BrsULb/slmWySm5HIiVf+y3dH096p3ZO+dM=;
 b=d79Z/9x1Oj1XQrTfB6qgIZjTz6PAypF0+eEm+jGaItMWm2K5jG4kAd0j
 1lYZjeF2DY0c/fphJ8ClcBlZiC8YwuybYZOIiXZswHQm9YejDAT7uy2N+
 IHNHI1doMzXhSqg97nGrrik4gkTY/1s6lxIgA/T5TPqIgZ/0LF6BxumTv
 FXVuhndkEpZouoO5gXWkeBjrUWK4Xz54ObZU57oyoEuZ+BB09xSNB7/HG
 5m6yZauwGOl3z8OGSNDtPfM0CiTcB+KdEdlUBs9E3yZBWx5ZqmUXHmIrC
 SZk8WXm3XWpMqExCyzTSbEYh4rdGAAubpUY/rmepIW3MIo1mHmaivfPs5 Q==;
X-CSE-ConnectionGUID: Cone4xiFR6GeDCYyu0IgEA==
X-CSE-MsgGUID: 6sVryCU+R3SBIgbzNGki8g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7482654"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7482654"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:43:51 -0800
X-CSE-ConnectionGUID: zLINg0HAQlyKo4EmQcIBJw==
X-CSE-MsgGUID: OzJYYMlKTbOOL0OHF1ZcsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="17699118"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:43:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:43:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:43:50 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.70)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:43:50 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by DSM1PF21183B112.namprd11.prod.outlook.com (2603:10b6:f:fc02::145) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 12:43:47 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:43:47 +0000
Message-ID: <b97b6a3b-0357-40ba-aec5-e05c4eb80bf5@intel.com>
Date: Thu, 31 Dec 2026 14:43:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2 2/2] e1000e: remove K1 workaround from Nova Lake
To: Dima Ruinskiy <dima.ruinskiy@intel.com>, <intel-wired-lan@lists.osuosl.org>
CC: <anthony.l.nguyen@intel.com>, Michael Edri <michael.edri@intel.com>
References: <20261123183956.1177222-1-dima.ruinskiy@intel.com>
 <20261123183956.1177222-3-dima.ruinskiy@intel.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261123183956.1177222-3-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|DSM1PF21183B112:EE_
X-MS-Office365-Filtering-Correlation-Id: 5161ecaf-ac71-427e-bd5b-08df673bb639
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|261223233116899003|376014|1800799024|366016|11063799006|10067099003|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|261102123227099003|261021123027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: X85DMIKvjkPpTUrNUzJ2fffteeLEcwUe05qV99QmCmBhw6rezGLqh0gkhQJpyQNSgB7x6hckQyyReFaSrdZfR6hQY3P2fMxtzJycQpI4nBAdFF1RHWoRgp0rI2cEOlFcC23kzbxU1jtclvLmTboBKKn1Djli3wueKKQzzDavy8p4u1OPOPyXG2O8U3Kg2iBe18eaW5c1SHPmaiXHths/oPlgsO+nLKk8IuMGMjSZF+4YrrNMPsZN1648GAkgSXhLDN3nz5gQDJ9rXqnpVjWqOBCaykVf21zF2jjGsc7G1ICM60lTp7SuHW8MmHOCtPfA4fHHlydCrut/PxLmKYWQCjsxo92nFGTnraVnSuJPiIqxbsxM+HVxPqkCdtaQg/IwHJaDEMIh51jyNRHXe4EjXLWy3rDr5b3/4C9AsNxXVtw9AjR29loOVI4+G80kXQrJQJITf3mT46kQKG0tL4UxV8gf7qO49sMnK/0X43RQugTPiOpulMXK2tgXBMGn78xMy7BNw31kjEltuVPJcYKzQ7qpsNdcNJl+kcTAIG/fKN5mS8K2vK66w8hSj98MXtvhh0oABOYmLu5QNpZUQB7iL+tsA4nAkRVNspTvahQft5GfhT8zgWxvgI5ggifRrroENpwDpYg40P5z7tc/5lO+BtLGP7HR9JWKlggDdE211so=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(261223233116899003)(376014)(1800799024)(366016)(11063799006)(10067099003)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M045NHdWNTh0QXFOZ0VKRStUTUI3QjI3YUVlZmQ3OUJyTkZoM1pZZWh3Ylpj?=
 =?utf-8?B?M2tRc1d3bHkvdzVwUVlub1pBR0prWlRsZEo4WjdhSTkydUtoY3dRMWZ5S1Zk?=
 =?utf-8?B?N0VvdnhSMUFTMkRsK3BxNHpqUkw5SE1tREZDeWRnL2tiR3UxbUJHNnAvN2Rv?=
 =?utf-8?B?TGlmUVVJWXVCVmZqNlBqVExKS1lnUDJCUk9IOSt1Y3owVk04UWRpUFl5bjh0?=
 =?utf-8?B?RnpUUXNiaXJzQTNUR2dkUVR6V0trMjIxTUlreWhiT2lROE9VME04ODNCS2lt?=
 =?utf-8?B?RDlOZkhxVkIyQVEvU1FBS2dueksrY3VvVXNnRXRxS1lSdmd6ZUVoRlVWaExo?=
 =?utf-8?B?Y2EvR283QWllMThRWGl6R21ncGxQeGlvZFhCZmVxNDdub1BBaWVNS0VWZHN1?=
 =?utf-8?B?b1VrZWdiVHNwVmlvUldmUVUzaERoTjVqY01JZUQ1emtObzNkZ29VSU02Tndy?=
 =?utf-8?B?d2tQdS82WG8zTWJFaUZDNVpBWExzMUZpa1ZKcUZYVHRpcklZNEk1aUxhMWpM?=
 =?utf-8?B?QmF6UDM4N0s0S2FkYmFLdzBIT1hJVFZrWEVwbHJGMjRXaFVzMThCMGlORFBP?=
 =?utf-8?B?NW9pcy9URWNwM09IUmQ1YlF5OHVVaWI1bnhrdlB5UndZZVJIcW9IS2puYkIv?=
 =?utf-8?B?ZHpqaTBqa2llMFZhUkJ0WVVBM3FEWEhINzQzaXNoYkVWRmw1S29ZNE9VWDlG?=
 =?utf-8?B?anVZQVNMZTNkc2VwOXJFSndGQ2FIdnNvL2pCcWc5Sy8yRC9uWG9hbytWRERN?=
 =?utf-8?B?RzlKaWFjaWhIWEowampYM2Rhc1YzNUhQMGdUNytpQmEweFRRb3YyVGlJcHIy?=
 =?utf-8?B?U3B6dVJtVllGTDFqSmcwdGVlQ2x2NE1adDZWKzhaQ0h5SUZJQ1dRNG5UcFpE?=
 =?utf-8?B?bjlsODRKYno0eGtTcDUxWU9ieHpPUlZ5cmV0OS92L3FMZ2JjT0pjM3lPYVZT?=
 =?utf-8?B?SXFLYkFkM1hLM3BVaXNVcmpiR3JqK0VFOVc3dlV5YnNlaVBrR2VKRzBMdzIy?=
 =?utf-8?B?a0pHNnZJcXNyUm1OV3ZKQmcyd21ZMUkvTWRWdHdhMzBuU05MQXUyOXRZczBq?=
 =?utf-8?B?UnRlckxVRmtBcUxlUjNKS1B0VEJUcVFjS3NsSC9wRkUvZVJnNTZrU1BSa05r?=
 =?utf-8?B?elFoL2RINFJVanZDV285R0ZEdVdKc1M2bjJibmtmaHJZNG5HV3hlb2pJT0RK?=
 =?utf-8?B?blZwbTcwZEhwa0V4UGhHWHNEMXFDc2pZL0tMd0FmcmNwakg3amkyd1RjN1pz?=
 =?utf-8?B?b2NpcDgzc1pzaVBia2tOSzJHcHRWcFBPMW1oeG5vWENDOFowQmc1ZzVUcFlX?=
 =?utf-8?B?YTF3VTNaQ2RmeGJ4M050YmYrT0x2WGVlTnVmbGdnRnBpUGtBMGdWL1pseEts?=
 =?utf-8?B?aG5DanE5TEFJRGVsNGErYVdJc1d1ZnhraUdTeEYxWFhJVEV3Vm1QNkU0ZWx1?=
 =?utf-8?B?cEhnNFczR0tEVEIwNFh5dm91UXhnRHF2L0FXSmUwekpzV25SU0xSalRLTExw?=
 =?utf-8?B?RTlkbWNLakY3a0piV0FEdkx3aWh6WWdWUDRNTXkyOG5BV25hcmNSM1pnRGJP?=
 =?utf-8?B?b1A0VG92TDAxSFpybk5MUnhkbEQyNGcrUGlxb2Y2U1RQdTN4L3Qzd0lmYWlX?=
 =?utf-8?B?NzlPd01HYWxPTEViYTNYaXNtUUFVTE9SR1lSZFBWRngxeFZLK0lkNWRmbjJC?=
 =?utf-8?B?N090cFV1Y01qbE1hUHcydlh1Tm1nK2VkZWgyNnZ4M200d0VYcU5DbEdUU25Y?=
 =?utf-8?B?NUJoL2pWS2tkdldNeU15U0tMRUZUZ1Bxa0FYa0xob1Z5d0ZOdU9BZ2RWc0o3?=
 =?utf-8?B?RGVDNm9yYXYvTUloY1I1TlZqUXpMVlYxUTNuUVBsN3lZNjZVM0hFZEZsbklP?=
 =?utf-8?B?ajZzbzE2dERYakF6VGw2RTdRRlV2R1NSSEdzSndqeTVUU0l5VDZ0T2s3ZWF4?=
 =?utf-8?B?MC9seWJLV2VmcmRJalo1aHhFeGpyeUNMZ0Nac3NJVVlKalZlbFRJcmxpcGYw?=
 =?utf-8?B?NFdpblM5OTR3VzFYQW1pN0NYN015RmRQYk1XdnJ4MUI2eE1vU0RkemVIc3Iz?=
 =?utf-8?B?MXpjL25BRHNrc0NZSzZ4ajBOdnFib0RZcklMbnNTZEQvcmM1ZmZSTGw4QWQw?=
 =?utf-8?B?Tnk5a3FrRzl5MjloRE9oUXRQbzFsaE5oVzk2ZDdaRzZFREFkTjZmcDBMWHZk?=
 =?utf-8?B?NDVUUHMrN2RGd0hjTFBLYUVkNHZkbEMzMHVxMmFjTEZNUER6WEg2bjFydXhJ?=
 =?utf-8?B?MTYvK3JibGN0K3RaR0Z5aFRoSEFHWUwzNWF6QStxdWFaRVZPNnJpVUJ1RnJ6?=
 =?utf-8?B?WlJqam5Xd3dqZUhZZUZ3UEIrRUNmVVZwMk02c2pqOHZvS1QrWTYvdz09?=
X-Exchange-RoutingPolicyChecked: TFNxQ30uaeQs9dgAFXsZ1Cn5QmIrqozj7wLhxuyP007MF/L6tcQe2qIzh//OWTDQkG3hqE+qF6MmrUCH8ytXPJOX3v0fdLh2K2gqKlSJvVS/7nFmF7md7wDGp0bQNKHmEHoXntH7OA7JhlanpVBiNROF4LF7VM/F0IBB8CIMur7GPk5+4kNDSS46s3xhrAL13soq4ImYTuyKCI1LgLRCDqWJI0Phf+jiCMI6ryjy/VwrM5UfPrirM0e4zyK6G+qr7hmnwOb7WtUpEo3jmj0VI0bPncAkv4JbrfONUKdCbMLkxzTXn21lFWnm2TFvi8q091CIjaCgH2GXbwt1lFxKlg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5161ecaf-ac71-427e-bd5b-08df673bb639
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:43:47.0570 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zbdhBqpX9nFt7kVE83ybJ6Am3RiIvCRGxGYKP06otxzzBNRy5Hb6HjxpFIiTkdqhoxqpp6f5wGxtDa3xFmQibw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PF21183B112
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23/11/2026 20:39, Dima Ruinskiy wrote:
> Commit efaaf344bc29 ("e1000e: change k1 configuration on MTP and later
> platforms") implemented a workaround for packet loss issues when the K1
> low-power link state is enabled on the integrated LAN on several platform
> generations, between Meteor Lake and Panther Lake. On Nova Lake platforms,
> it is not needed, and may cause noticeable performance degradations.
> 
> Now that board_pch_nvp and e1000_pch_nvp are distinct types, add another
> MAC type check in e1000_reconfigure_k1_params() so that it never applies
> to MAC types before Meteor Lake or after Panther Lake.
> 
> Tested on an I219-V29 (8086:57ba), K1 enabled, 1 Gb/s link. For each test,
> first line is the result without the patch, second line is with the patch.
> 
>    iperf3 TCP receive, 20 s runs:
>        16-50 Mbps, 72-208 rx_crc_errors per run
>        949 Mbps, 0 rx_crc_errors (5 of 5 runs)
>    UDP 120 Mbps for 120 s, 2 runs:
>        0.55-0.67 % lost, 1855-2651 rx_crc_errors
>        0 % lost, 0 rx_crc_errors
>    HTTPS download of a 4.3 GB and a 3.5 GB file:
>        5.6 and 10.3 MB/s
>        74 and 59 MB/s
> 
> Fixes: efaaf344bc29 ("e1000e: change k1 configuration on MTP and later platforms")
> Co-developed-by: Michael Edri <michael.edri@intel.com>
> Signed-off-by: Michael Edri <michael.edri@intel.com>
> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
> ---
>   drivers/net/ethernet/intel/e1000e/ich8lan.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
