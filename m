Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A08C608A20B
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WunGxnaC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFC2cU9p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 786C8403B3;
	Mon, 21 Dec 2026 18:49:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h4sj6Rq-jtbM; Mon, 21 Dec 2026 18:49:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E316540475
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878943;
	b=S0KkOq44ZpRKjdne4ZqkdAbv0mQ+d5+F6mbjsFpeUgqgl2dFLaTjJOynpMq14MUEvAwq
	 lYqoatU5HkJkVr5oRof2hIlfYpylXlqcTts0mjRGRE053ERb7SATpeoEF0Iq4UuOkpbBB
	 q7cbKzjBhghiKD8ERlnxeV5q0/GcCYj6PufyOiyARo8nOLW7TefbE7esetE1Pep/NxYJl
	 rx66rClFdVcLssGi0keRROLvD4B3vktq0Y6MYvNbBuj/rulMplkYGb95h2RcD/WUxWnyT
	 dkQLUFiHTdl3RHzrRtvb8WT4IJkBJ/1UKS7zJR4P2V14Nc/2lxfASj4Y3K3vzA1//kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878943;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=JHjQy2pIeZe8I7nxzpNnqlivC/kT3Wgt1wBNkTG8Cug=;
	b=SSAfyVb0KtZVdgBdG+Wm8icJ9Fu7c7LSh9BzwxlWRiMIyuSUlTP9dYvH0rWEokHMyEaP
	 bvOBKhqSr/epf4aLkVww7/MVLX7hLJDd4Bv9yL9qx4NY/Ct42aPE1iM9uu4ng6PBdQATE
	 cE+jdaq6O9XvFuLfSl5/bmiVroyK3fQqwEp2k053z2s9F1TgEO9FP3XkWtBOmczcOZm+b
	 bh7mQuzrpkVfIx5q6mQYo5YvfLch51y1aVzxFXbBKjU0MfDEl7Tae+wp72OD3+7X26IU7
	 FdDui39GnbxzTrokHbXeF7Nos085uIIuvEjsPrRoodsL1D+8KiKX7TmqqV0zmRov4fg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFC2cU9p;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878942;
	bh=JHjQy2pIeZe8I7nxzpNnqlivC/kT3Wgt1wBNkTG8Cug=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WunGxnaCAVztnBJ+xKUCiTllmQuKcXyMIOAUpPALl+CLGbVMAMMPWJ5jTQio7bUDe
	 8E10hq8tHl3ZjqyVUQeCvGwBjdSifReobniF/oPOxILsVVNjlXeD4HjPxFnr+659Lm
	 gXktOUIeVL1DZwiv/3QXL4C1muRFKr+ygf3PimbXqYWDDbpsA4KKqQwHCqYflFuHE9
	 RvRkYDad5kmbMk5rGpdmD1q3Yc1/CFcQ4Bq2/aB2f5LiI+CFc0yeJZpJDJe3XkEjv/
	 tyxrjwKyCvXvlGE9262MO+b9GTY0Og8jghCrfGQSeAFBRSpZ4LXP96z4Iy+F9/hrQA
	 DDSeGJgW35vmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E316540475;
	Mon, 21 Dec 2026 18:49:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 160FC105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:49:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EF9B2403B3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:49:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NvPqkVqA6Slh for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:48:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E1A840475
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.18;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=KFC2cU9p
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8E1A840475
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797878940; x=1829414940;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=JHjQy2pIeZe8I7nxzpNnqlivC/kT3Wgt1wBNkTG8Cug=;
 b=KFC2cU9pZklH03YGoazs7NLeP4wL3grTuQ6eQ6uZhvT2QRauFbaUsOyI
 AUvs3rTG44zs1PPipvRuLhxjsv1xGTXi7oZkfJqbsc8S5c5XGZzcccKO5
 vzsnMwl6O++mMqrlrAJtorh/AVzhStWyFAInS3FIhSSQWPXxeScaPC7T6
 xoaQVpoloXdMCL6+bdX2UwyfRtZvi9rGZN6J74pkeVcge0hHNsCbsMcbk
 W9EUscxeM+qJJwVmSgD2Vc3I6Rrmb48WjsmYNvONvGdmdASaVWHfALmbn
 YiK0ld7R+HUGgB6lpkfRnT4Gimjk1REaTq0wc8U/4kvco5X/JJoUG15iO g==;
X-CSE-ConnectionGUID: UIXY/g+JS3GTt33qNGabPw==
X-CSE-MsgGUID: GHnwb/T6RgWTztFeZn/CTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6992344"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6992344"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:48:58 -0800
X-CSE-ConnectionGUID: YvJwaTz2SQyrbbDw+wYTwA==
X-CSE-MsgGUID: tAqFjzcSQkWBSnO9iVuDLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18588344"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:48:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:48:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 10:48:57 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.56) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:48:54 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by IA1PR11MB8199.namprd11.prod.outlook.com (2603:10b6:208:455::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:48:49 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Mon, 21 Dec 2026
 18:48:49 +0000
Message-ID: <50e59b0b-47aa-4fe8-84b7-701d819ceeeb@intel.com>
Date: Mon, 21 Dec 2026 20:48:45 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 4/5] igc: let dev_watchdog reset the adapter after
 a Tx hang
To: Steffen Dirkwinkel <lists@steffen.cc>, <sashiko-reviews@lists.linux.dev>
CC: <intel-wired-lan@lists.osuosl.org>
References: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
 <20261123-e1000e-tx-hang-v1-4-ecb4309942f1@beckhoff.com>
 <sashiko-outbox-230897@kernel.org>
 <cdf95f8fc50d0ac6374eec389ab1c9c0acd6bc84.camel@dirkwinkel.cc>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <cdf95f8fc50d0ac6374eec389ab1c9c0acd6bc84.camel@dirkwinkel.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::17) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|IA1PR11MB8199:EE_
X-MS-Office365-Filtering-Correlation-Id: 086a5394-2017-4958-a637-08df5f930d0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|6133799003|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: Hw12dTBwCGiHqD68zly0X9BbVgAcX7fkwmGZ/+thgxTPcQVbhKBJp9DzHZ/f2pWsLVmZHzoU8oobTUaZ9oePSf7Yf+E+QEBuas+GO7+sBf7Aq0BHeonHVAGarSAIasQ7HYCxcCpCma50jgrzaLdWF1dOC12v5xhCXe/FcGbAP3exPUTYWLqlP/wummOggAep3Gu9ROYWzHj4eDRy9k6zgkb066YxTfFZh1NFeVpcFNGCYZjkIq6fx0axEDATbqpsW1DsaikrgpTtK7varLR1WF3QlALTx908ysVl/nKQLpTAx8oZViYg/nTAB9AwqaIyFp3anchqs2FvncayfaT6zK3awIp9oIB92IsZx03lF1sipcgLMRsOP12d5iJo5ZrIy43hifBCqGX1ZQhxrqYs1FgFRyLEZ7CWIZLAubrYrGQJGB2RTtKHac+6PoiskMFkF+ZlcO1uBSU6BJU0m44svpcpV2aEmkXORAaolu1a3GMT3sq+yethnHxXjA+/Y4BfNqXK9VudcNf44Rq237t1fdltDz9f/zfNF+4f1XfLmap0IUse2PycIrIr9nOhfkcF8yyIZLqn4biAbZqyztWelM9mkSIUcf2VvEEGjDn3g+7cQmIqUeewa9uzQw5j5O+ue9FcXn0c/CRcC4uINrfARlWQrib2vby3pXu7eV0VQQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZHloNkJPTWh4WGZTWVg1ZVF1RFdNdnN4MUJVcFE0TDYxeStLRUJsNWRVL3kx?=
 =?utf-8?B?UzFnYmNzUndxNm9uaTNoVWJWZTR0dnRlWjV1WU9Ub0luZC9BSXBrTzNwRjc0?=
 =?utf-8?B?KzIzOGNkMnNDcUVacjJtZkUrdVQxV2c2dERoUTNSazlIejhBVVRONmFiUENV?=
 =?utf-8?B?M254a0twVjI0d2hoNlE2TElML3lYMTNtVVFpN0lvU1ZZNi83T2txK3dQRE1I?=
 =?utf-8?B?RlM4TEo5WTRuSmFnVktnU2p1VXhjOHZnNTFwOFVOa3dFeThibWhnOGpFZjZV?=
 =?utf-8?B?RzBjbFJVbFFyczFNeHVBRXBadEhYT0JUMm9aNkcyUjlOdmxybDFnTFZ1Vytv?=
 =?utf-8?B?T2NOUnYzTHJZTlo5eXFlb3RMVHdiNWdHTCtPalZzVENyL0lZaTZJY3VRRFNT?=
 =?utf-8?B?TFpQYUZQaEV6TWFqZFo0eTBmTFFuV25DaGt6Mms0RGNTMDM0UFREcll4UXB4?=
 =?utf-8?B?ckw5ZUlCVE1kQWtKY3laeFh2cUZtV0oyV3F2QXhEa2JXdkE5c0Z6SUg3dVpH?=
 =?utf-8?B?K2hlVzBycURVemdNdkxCanMvMlJjcDVOdnJkUHZSVVU1ZFFNbEtnU1F0YzRP?=
 =?utf-8?B?TXRTTG9ZUXBRSXl3clpBb1ZwT1draC9qdDFjVVNqNUNpdU5FKzk0bTBybGNX?=
 =?utf-8?B?SnI3dU1uUnZUTWxvTmY3RjBxMi9tT1FSOHhOdmtWMGxQcEpsSTI5MmxmMmVE?=
 =?utf-8?B?L3JuSURXcm5CbjJHRmZ4cUFFRFI5Y3J3dzlrbVdnWjFlWmZ6WWdocjk5L2pw?=
 =?utf-8?B?OWxUMDhoMmV5T0VTSTliMnFsaE5IMUNWYWtod2RqSXNKb3QwQi9ENnNmK1ds?=
 =?utf-8?B?Qkl5VndLQ2E3OVVNS3VjcCtXcFVqb2k2RjR1ckFHM0hsSm5zeXQzS1F0cXB6?=
 =?utf-8?B?bzBOWFRLc0dyaTVUaXlLdHRqRUZKWlZsa09Kd3R1bFAxR3dha0phZW42a2Jj?=
 =?utf-8?B?aWRNQ2xpOVNjeE9BZUdQajYxakZ2NGRmOXpFSFhmNk1YZTZmcjN5OEpsUnhm?=
 =?utf-8?B?U2lnM29BM1hyWWxaUmpSVUoxZDc0ZUpaaWowUEJCeFNXWFNZNVFEQ3pQR3dK?=
 =?utf-8?B?ZS9Rd2llcTcyZ1JOQnZyOHo1Q01Vb2pjSUR2VEd2L2oxS2xrRzc1ZVlEeHJW?=
 =?utf-8?B?MGRqeXBKazBqNEVNSU12Rm1wUDNVSGVlL0o5d2hOQ0FPOThKSkYyeFpBNWVC?=
 =?utf-8?B?WTBicHdNTndITy9ISENwWXUxYzBSdWE5Sld2YU5kMnhWck9UNWVRL0xuYkxP?=
 =?utf-8?B?WG1lbElBamZKaXoxUlU4bUdKclIxdjkwNE13V1JmUFA1Q3B5UUpjNHJEdHA4?=
 =?utf-8?B?NmtSM2E2WXNjM0hxb3ZtbWxZWm1NcGhCVGxYcXBlTkRqQ1c0MEdET0FsaFF1?=
 =?utf-8?B?ZEpYRytUQmYzRUkrejJkbG5ZZVFJUVVlOE01cHFxemRYRkt2SURnOEhJcll1?=
 =?utf-8?B?QVpJV2RiTVMwN0hidDdoRnk1d2xzS0luYVpGRlpYZHUyRWM1eHdjV2ZOODl0?=
 =?utf-8?B?SXgwU3V5RFl5MUxlYVdzQ25lbmFWQUNxdjBaN3JMMWp0Z093YTE3YzVBNFo2?=
 =?utf-8?B?Y3RLQ0t4R2NwNUNFWnU3a1ppZnE2Q1FQOWVvK0J2djhyYjlsMHBCTTdvUElD?=
 =?utf-8?B?OU5ablVpM0E2MG9WTnpYdmhRSmdQdFowWk5QNzRpT1BLZmlMeG5LRTNDb1gw?=
 =?utf-8?B?RlN0RWtybHhHVVNFS1dtTGgwcXE4Sm0zeFpTRTV6aXA1eEkyYkgxaC9SZld2?=
 =?utf-8?B?SFk3R2x0R2IxR3JMZDAxK1hWOUZkWkNLaW82YlBIc1MwZ3dReEVKYlJFaHdG?=
 =?utf-8?B?MDlHdm0vT2xGa2hJWVRyT2lnYjNJTmo2UW9WaWswZW1HWXNCT010NlA3cFhn?=
 =?utf-8?B?dlJmcnhFWGNrWDJVOGhDakVYUTRaQUlEZzBtelVpVFh0ZVJpZDJiU2hqUXhI?=
 =?utf-8?B?NGp4V09MNFMvbm1uRmZzcU0zWlU5eDUrUmdrMDlQcGhnUWdPUlp6ZGQ0SUIz?=
 =?utf-8?B?NjZxRWZ5a05ySFdSSXJpcEsraXVMYVZ2Rk5TMkFnVmFVcWt5YlYyVzE2Ty81?=
 =?utf-8?B?SVBxWW5xQUJtUzlxU2FPdEhkRk1aR1lrdExGakk3ckRnZCtFUjhuempaQ3pQ?=
 =?utf-8?B?MzdUbHNSRDNLZXU3ZDQyM1FxZENMRnl6TVArNkJGSk00YXhBMFpQMkdqc2pr?=
 =?utf-8?B?M2luRHErVi9mTWttaVkreUNFOE1JelR5RFVWQU54UHZYdjA4Qy9aUlA4TDBK?=
 =?utf-8?B?dllFalo0bUVzVmJCVWFWZTBLc1JHbnJNcEVzbTl0UTA2VkM5L3M3V2Rackta?=
 =?utf-8?B?Z2VBRVg4cnVwNGx3Tngxc1huMTZGblNpY0JWK1hheWN0NVF2WjFRZz09?=
X-Exchange-RoutingPolicyChecked: jE0cAkfWzhx7qhsJ3Uz/pyrB11/19Hh4eXubCli5QkjOZqBXUWr7Fvi+wHGTy/MRT9NBtm8GaVEu3fNpEj2eAsi94eSO2431oe5pyPh9EPBtPxdD3Y+m9mFi/0f/EN4SxI8Yva1qWbNULxDOqd/fPLCDWC9/cL+/03n0IvW3sOB01u1xtlL7HBx33d1bVd9UNPdMky5UthXsLY+5BlRGfCqySPZyKnPSBgWaPpFu7DSEJPwlUCNb82ItAIi6nXbDLGm+SgqEHISim/PzoNNkV+cN15bZSBKe0HGsNtM53B/N/aluU3JkT+GDoJ9whrMYBYE1h4tu59fcBOuwBnmXvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 086a5394-2017-4958-a637-08df5f930d0b
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:48:49.7191 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o0qi1gxzqhhHzIEGCNvqA0x2WbBO+lM32AnKGxb9+uWfyzG1xq8B1HY4YA3dmhID5R43yqegRzMOpRRw041+hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8199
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/11/2026 14:39, Steffen Dirkwinkel wrote:
>> [Severity: High]
>> This problem wasn't introduced by this patch, but can a stopped Tx
>> subqueue remain permanently stalled in igc_clean_tx_irq() [1] when
>> CONFIG_MAX_SKB_FRAGS is large (such as 45 for BIG TCP) and the ring is
>> sized to IGC_MIN_TXD (64)?
> 
> This is a problem and I can reproduce it on igc (I226) with
> CONFIG_MAX_SKB_FRAGS=45 and "ethtool -G <if> tx 64".
> 
> This isn't a default config and isn't related to the patches though. I can send
> a separate patch to fix it if desired.
Thank you for confirming. Bugs hiding in corner cases and rare 
configurations are always tricky. If you can send a separate patch for 
this, that would be great. :)

--Dima
