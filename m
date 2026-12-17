Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72BF606A687
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zPCABntK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gK1+7oOL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A40B382045;
	Thu, 17 Dec 2026 17:38:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTw0ezqEef6J; Thu, 17 Dec 2026 17:38:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0B3581FA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529102;
	b=JavRFrb1U69q+xCOO1qrl+RPesdqpOwhuVpRXnP/7dFYNaWbnJaLNO2BTW8yr6O/6fTv
	 iSGBMlFRZe9kFMRcZqIv847cXgSfDwvo0dom12JK0B9lnMrs9eZrmlGm6A1jh7SO0Z+Iy
	 opSKe4oX+D/lwHjSZKhXQtgI949zvm40YO/Aid+OKDVQ8MX5xyJjN6JPN49KawC0wFHKR
	 KvZ2hY7eSVywQQ46OJ7sWHmsnILxCYeLUa+pPQwgvT4GJlKK+G04prJ3LQpgExwa4702F
	 gxHEthKUHHDm1bvWZGUYU/2idqM0TMXvFZpMXpBZDPrpJoB1hJ9NkXTyz1HW3T9rbfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:Content-Language:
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
	bh=F4rK3yUS2D/f9iamA0NE1Pr2e6prh8HKP6GgaFEvuFo=;
	b=K1zE/eC5KO5a7EeDlytGqaPNK7NpWMv1Rk8oqnCThjb6Bo+FSn3kggsHE66uM2Qgvq7d
	 rRTR2bp8oFRSM7SB/AhjbRR08qMyYJMTK/12vCZCsat9uCcYm5cKpqfK2kWi1kF7pVe4V
	 x+n2FSrMTjDN31Wy9OiRdH90qez4hQkepa9GDjGc5v4+RBHSTQxq1l5345H02SQ2ypeQN
	 PzPSXnQ26UTQX/i3ShKJsm+MwzegpAAFYaBdBhIykMdOumc0Ou9LXtI7kIUQ7zdqetnDr
	 lyy6yQbxd84tmh0yojdUuT5Bg5s8jwt7ACI/hVzZIZDxasSv9A9zbXeFJUJhCYcV77w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797529102;
	bh=F4rK3yUS2D/f9iamA0NE1Pr2e6prh8HKP6GgaFEvuFo=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zPCABntK53LJevlQhLRmG/y29TGt/rXPCWGRHdcJUIvTF74hytrg1zzEIZy2Au3Hv
	 tksB5Da9cvTvb8AyNxQqk+xZ1tvfuO6ka/dFgy0QU/GIYgBmCLaNf/FM4OKIe/1QGC
	 Uem0H6msmAadHJYSNT6W5Z179gs/JsE3OWlcRM2TwaPxR+3Q8HB0lSZ90g1bvDm4wt
	 hnb4TFMBYYvHmktCNzS5xO9qc1D7DDSDHfHEk9Ct16RxJrk8oh7hZbBHmNqx/IIZZY
	 CHEHCMNC7pbyDNrPWym6iMDh8FBdu6GMoREyX9Kmg/jHWxO7qD9F4xqW0qs0B+3hOK
	 PjeqRnVT228RQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0B3581FA1;
	Thu, 17 Dec 2026 17:38:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 455481BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:38:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B20760B02
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:38:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIkpqZ32ilFl for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 17:38:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76B7F60B97
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=gK1+7oOL
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 76B7F60B97
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529101; x=1829065101;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=F4rK3yUS2D/f9iamA0NE1Pr2e6prh8HKP6GgaFEvuFo=;
 b=gK1+7oOLxS8ZW+E5sijaHJ9L3yA+DzU6cF5W+a0dvYqlPhjqzZV4W0g4
 6P8SRWCB3aQCMsb5uBDinzQz8+uSMKGTwWIMo5mMSlpWo57zHKbFLKeed
 4eDqcRHVA6aUfsRFKW2KahBXQirGfFQYRXrD5MLpLEmbbo8C9i85Vbm73
 8aK9/e2Z2PUlxh4BxBPCw43BBqBWfpvQfLj1xOrLdYYkAanJ9h989F8oM
 C2cAOtchULRu8UjUmMC9lneEeF3/ukZbyZsQZxcYmr0BdqAyzag3LlDZa
 3NvpxSTYGBMY4lxmt5VBl89Mry70ibgz8qu4WL0E81f61YnFO8+iVEiZO A==;
X-CSE-ConnectionGUID: eZRLpNvmRuu5B2CGT1uqTA==
X-CSE-MsgGUID: 6GCS0fJaSj6GdRqynqB0xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6668910"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6668910"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:38:20 -0800
X-CSE-ConnectionGUID: 6g1CUlxtRDGUOYZuyII3Jg==
X-CSE-MsgGUID: LAoJktvlQee5WNpkdjo9Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17811307"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:38:20 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:38:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:38:19 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:38:18 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by SN7PR11MB7975.namprd11.prod.outlook.com (2603:10b6:806:2eb::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 17:38:08 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:38:08 +0000
Message-ID: <ba67c732-d8b5-4177-9dfd-a079573f1a64@intel.com>
Date: Thu, 17 Dec 2026 09:38:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 5/6] ice: store cached PHC time in ice_adapter
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-5-0ec1a718cb8a@intel.com>
 <sashiko-outbox-274315@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-274315@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0051.namprd04.prod.outlook.com
 (2603:10b6:303:6a::26) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|SN7PR11MB7975:EE_
X-MS-Office365-Filtering-Correlation-Id: 52c2a531-2242-4cc7-cf38-08df5c648394
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|6133799003|261022115727099003|11063799006|4143699003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: fXw1/k4pLihHAkgvJJXdN7d7wOTIsGc/3x9uRAgM1lNyjCGzft2lqUhV3n/hRRw0DbYwbR8TxpcxH75PM0Rdaf5lUKLsCq9fO5812QE6PFKhN9BgqkkjKQ7q4bTBLyD/0Gff7AANWdJzT9dTyBJ0iOrwdzOPrUfdsm25QJ1V79ndCmFmcn/LLKvb1zbrT7pxo7xM9fPauobIOq7uL/uF/r3ldlEPGfvSM6iEueCeBV/Smx/2JSuUBadFz8Go3tL4P2eA1MvkpMCCW/OH/yl/qEfqnkKBV0Xbk6wMQFYzOtaU0e63cWMBw/Ea8XWdErrCorqoO+cs6m8nRroKp4f7CcpVTvthY3GZbJacc/X17ceMCMEFIDv/6L4qxwEufiwbI55/FzYfUw7+FuujfcqPiPypHCJ7v51RkgoQY4MAJ7wXx1mjR490y/9W+dqd4lDECBTZxwIxf+zbu/xyi5YVHuDIZ/eRuGlIBH1X8eCPJBzfF3q4ZoAbAX3qc04sb9BRK51bOgPFtbnnw0XbvPXswPYE30DxV1GsIBbxr1j0zzDl9Mecba6zd9w51KXcxCDaVv/NHxZ6R98J22uA03KZo/HMKKwHdTccC7wfYTTtgLI/K4DSLy+7r3nQkz3Cpf1fcsV9z2bDYeZ+jUoXv5eBrpnwVhRUUsslVyCGCWVV5p0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(6133799003)(261022115727099003)(11063799006)(4143699003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVZuY0dlOWNjeVVSbDRRL0FBcDJJYlpYRUhZcXA4aW96a0cwUVI1SlVhVWpN?=
 =?utf-8?B?NzBWcjhQQkpJTk9BUTNFNzdsQnRudVp3aThtTThvSklxZXhxMTJUVldWMFBM?=
 =?utf-8?B?L2dkVDJrdHlPN2V4a2UrRzhsWjdOOU00Z3J1UjExcUJEam5GbUkrY21ZT0tI?=
 =?utf-8?B?WnhPYVhudlFzQmlSa2svQ01qQnVCbXVlSDJDMzROQUUyQ0pqR1lxdTRRQWtr?=
 =?utf-8?B?cmVINkFwQmtqWTVhby94WUFwbmQrN2EzNnd1U3hMRXVrdmJQY2k0ZVRFSTVu?=
 =?utf-8?B?MHUvTG56S3lxclAzL1VxMGhlYnIxdVZMYnhGRnpYMWdjS3FTWk0rV3pQYXRJ?=
 =?utf-8?B?Z0lzQU1iYkVIOVh5SE1ITWZmQnJ2bDRtWDZhUTkrTHc5VkQyZkRPOGtlUFcr?=
 =?utf-8?B?QTdOb2hpNVlPd0tTT3haS2FLNGZkQU4wbVFxQ1psbVNTWHlWQXN4OWJQWEl6?=
 =?utf-8?B?czVYd3BCOUZEZkhqTGJZeXpicGR3M1hmV214aldNanhRNnd0UjRzRkZ1ekI2?=
 =?utf-8?B?b2JQMCtVYzVhYlljNElTYkNjbEpMckdSbUZHMTkrNnFzbXNoWWI0VGg2MnBO?=
 =?utf-8?B?SDZ4NzNkeEp2dmtpL09jQVZiMGxkNTE5di9JV0YyeHNvNC9xbVludEFpL2Qw?=
 =?utf-8?B?UEgrMG5HVnA2TDlyQ3c1dCtsU3psRmNBenNVTzhlTkhBWEFJaUpaY0tuSTNj?=
 =?utf-8?B?YTErNE55QWFaaUh3K0Iwb3pIUk9Zek5JQjZLZGM4R2xia1JndjlmMnd6cm15?=
 =?utf-8?B?MmlXajdjTzNXNVBnSDlLMjJWR0RJTGhqM3lwQjNmQzhTQzZlZmM4cms2aERV?=
 =?utf-8?B?TjYxb3I2S3FiWVoxQWpSODF1ek5PaThXd1ZrVmpVQ1NWc2NTVTgxdkNldm53?=
 =?utf-8?B?bXVXLzNqbWVvMlRkZytxTmVSOE9RWGRQVXpqOERiSkRGY0NRTXR2dC9rVzFp?=
 =?utf-8?B?Q0hLck55S3ZaejFncjVJQlVOTFVHczEyY0xzRU5zemJlTk9hTytNTWoyc2FB?=
 =?utf-8?B?RXNpb0JPRkl5REkzRjBMeEs1VXlMeUFzMDBOSUNJWGJTVzNiSWJMQmZYMWRN?=
 =?utf-8?B?UWdtR2pBb0lxalh0YWU1aXNQZ1lFOHFSYnN4OEFBbVVxZTFGT1VrdndEd1F1?=
 =?utf-8?B?Uzd2QzhncDBUVnMzVCt5VGEydnIrNTJNSXdsZXlISTFsbG9DbFVpUnlTcVBX?=
 =?utf-8?B?N2Nxc3pOZzBqeVArUTIxTUJVWnArVy9VZFN6S3FZd0tlSTE3V3drNWs0b3NS?=
 =?utf-8?B?TjFYaDNNVUZwOHlPMVIzQTVoWGx5UlE5c0VXTDFwdG5vT3RjaDduMmxZV1F5?=
 =?utf-8?B?cTlFOFl4V3pRZ1VCeU5IeHNxTGFpOWs3OVF2bkEwZmZVZzVIeHA2RUgwcU82?=
 =?utf-8?B?UXlpdjF1dmZQUnVURUE3S1JrRTVRMEZMTVV5NlRycGVMWmp0blNKMjVyNWRw?=
 =?utf-8?B?eGpIbkJFSnJxOWpHbG9ZU2NwY3pSaFZ2NG12M1YyMkJyL2xSSTRrdmdpNXRz?=
 =?utf-8?B?eEdmQjc0dEdHMTdaSTZ5TXhFYzNDY0lQRGpTRS9GTWkySHR3NW9PUlR2NkZj?=
 =?utf-8?B?MTJhazFvaGhkenQvVFpoeGhaWkV0cTdha1g2Zk1iWnFubVNIL1BGQUcrY2Vz?=
 =?utf-8?B?ZHBnTG42Ukh6QTJhSkN5RncwbzdreE82WEF0TDhISEZsRU9EaFdKdXJ4WVJa?=
 =?utf-8?B?R3pkcDFXM1ZmelJzU0VZRXlNYlF0aXFDaFJ2SVd2Mjk2eW16UlJKeDl1REo5?=
 =?utf-8?B?NjdnU2N6QmZOL3ArK2U0QlZhRW9pM3k5K2hZc094cUV2QUs2RjBJY0c3c0lt?=
 =?utf-8?B?dllRb0pTL0lEZmc2cHZHRDkrblR3Q3ZVVGloRWdpajJtL01wVXpFcmtvWUdZ?=
 =?utf-8?B?Y2JUV29JdjJLV0Y0SGQrZGJJUmpQbzdtNUI0NitrV2FTOVduT0pnU3JQNzkr?=
 =?utf-8?B?d25ZUnJJWEhlRjdoU1JIRkN2eDBzVFlRQ29HZ2tUbTBMQTZpYUlGaGtHSWxZ?=
 =?utf-8?B?ckJPZ1IzenplZk9ORExlb1RXQ1pKM2h3L1hCZHVmaU41UlRxb2lMLzQ1Q3h5?=
 =?utf-8?B?dUZib1RuMEVieFpJOTQySjQ2bHZZa3MxYlVnYmdZSjFxaXVMZlpKUEQvNVRR?=
 =?utf-8?B?b3BQMFFNdU9Oci9DaGtmUnNmenJpYXhZOGNWV25yUGp6Z2VkZFJOQzYrZjVO?=
 =?utf-8?B?ckFBeEY0MnFxeTRXc0EwaERaS2t6d3h0R0FhKzEyUHA2U3F2VnlCa2lFSlJZ?=
 =?utf-8?B?a3FKWVB6TnBaeHYvdzhjakJwQ0szZWU3cHR5NGs3MGpaajZCOGxEN2JxOG1W?=
 =?utf-8?B?eXozREh0dTlWak9OZ0d3My9qZUIzTW13MjJLeUhUakxPTFhRRVFTL1U4aDRZ?=
 =?utf-8?Q?lOHD7b0bidkscOLk=3D?=
X-Exchange-RoutingPolicyChecked: hn1RHzGhty/5GQoPPhpHah2hfPnuyevXYcPDlug3lAZFG7ch0z/bamOfVi8+5+3k4BZv6T1aiSIUF7k/OANyY2DF/jOv/GG3dluOgxaJxFkItEpIkees77H/f7en6JORiExgUD2WW9VTlaIhZohimkSC/snrdsabLuH0xjDJUgz3MyX1oVjBKMYT+Z79yX0X8D07bEhmxxcWStbcY3fZh24SnQ2x1y5IJO1ps0kAED2C50+vCCJ2T0lw/WAkp1PvP8u+ZwpB3kC70gP4q/Zh+2hxSsIK50yArqPihbPBcmCgXUfAPOMEfz0LgP0gf4MjeVlMNUNqcaL5EXFyNKpcbg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c2a531-2242-4cc7-cf38-08df5c648394
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:38:08.5325 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lP1bLNm5GWod7PUFoC7RYq058WQ8Io4v/liV9HNFSRQ7PkRBuMm8TAWwI9lirwbUY7mWI1YGT0wL9uUTUMrl9VXbsRMLHHi+wMj+z+7t4/Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7975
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,T_PDS_OTHER_BAD_TLD,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 5:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] ice: ice_ptp_resume() runs before control queues and PHC are
>   reinitialized
> - [High] ice: uncancelled ice_ptp_periodic_work() runs in D3hot and
>   corrupts PHC
> - [Medium] ice: ice_ptp_suspend() and ice_ptp_resume() lack PTP state
>   and flag gating
> - [Medium] ice: ice_ptp_resume() resets cached PHC time even when
>   init_time fails
> - [Medium] ice: per-packet staleness check and duplicate latch read in
>   ice_xdp_rx_hw_ts()
> - [Medium] ice: unconditional PTP validity check at NAPI poll entry in
>   Rx clean paths
> - [Low] ice: ice_ptp_resume() triggers spurious late_cached_phc_updates
>   warning

Ugh. I think maybe I'll try a different approach by increasing the reset
level for the clock owner on resume to ensure we go through the proper
reset procedure.

> --
> 
> commit cc2d1c3f3ad5a1fcc68f1da3c7157078d40d5afe
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: store cached PHC time in ice_adapter
> 
> This commit moves the cached PHC time and its update timestamp into a shared
> struct ice_phc embedded in struct ice_adapter, protected by a
> seqcount_latch_t, so only the clock owner PF updates it.  It also adds
> ice_ptp_suspend() and ice_ptp_resume() and hoists the Rx cached-time validity
> check to the start of NAPI polling.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
>> index 6def9f277774b..a170022660590 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
>> @@ -5583,6 +5583,8 @@ static int ice_suspend(struct device *dev)
>>  		return 0;
>>  	}
>>  
>> +	ice_ptp_suspend(pf);
>> +
>>  	ice_setup_mc_magic_wake(pf);
>>  
>>  	ice_prepare_for_shutdown(pf);
> 
> [Severity: Medium]
> Should ice_suspend() and ice_resume() gate these calls on
> ICE_FLAG_PTP_SUPPORTED, and should ice_ptp_suspend() and ice_ptp_resume()
> check pf->ptp.state?
> 
> Other PTP lifecycle hooks in ice_main.c check ICE_FLAG_PTP_SUPPORTED, and
> the helpers in ice_ptp.c check pf->ptp.state before touching hardware.  If
> ice_ptp_init() or an earlier ice_ptp_rebuild() failed, ice_pf_src_tmr_owned()
> is still true, so suspend and resume will access uninitialized or errored
> PHC registers and write a non-zero phc->update_time, undoing
> ice_ptp_clear_update_time() and marking the cached time valid while PTP is
> in ICE_PTP_UNINIT or ICE_PTP_ERROR.
> 
>> @@ -5653,6 +5655,8 @@ static int ice_resume(struct device *dev)
>>  		dev_err(dev, "Reinitialize RDMA during resume failed: %d\n",
>>  			ret);
>>  
>> +	ice_ptp_resume(pf);
>> +
>>  	clear_bit(ICE_DOWN, pf->state);
>>  	/* Now perform PF reset and rebuild */
>>  	reset_type = ICE_RESET_PFR;
> 
> [Severity: High]
> Does ice_ptp_resume() run before the control queues are reinitialized?
> 
> During suspend, ice_prepare_for_shutdown() calls ice_shutdown_all_ctrlq(),
> which zeroes cq->sq.count.  Control queues are not reinitialized until the
> subsequent ice_schedule_reset(pf, ICE_RESET_PFR) runs ice_rebuild() ->
> ice_init_all_ctrlq().  On E810, E82X, and E825C, ice_ptp_resume() ->
> ice_ptp_init_time() writes PHY registers through SBQ/AdminQ, so
> ice_sq_send_cmd() fails immediately with -EIO before ICE_PTP_INIT_TIME is
> executed.
> 
> Because ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for ICE_RESET_PFR,
> the failed time initialization (and any PHC, incval, or TSPLL state lost
> across D3cold) is never recovered after resume.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 597aade0dbaa5..f874d688af7d9 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> 
> [ ... ]
> 
>> +	now = ktime_get_boottime();
>> +	delta = ktime_ms_delta(now, phc->update_time[0]);
>> +	if (phc->update_time[0] && delta > 2000) {
>> +		dev_warn(dev, "%lld msecs passed between update to cached PHC time\n",
>> +			 delta);
>> +		pf->ptp.late_cached_phc_updates++;
>> +	}
> 
> [Severity: Low]
> Will this emit a spurious warning and increment late_cached_phc_updates on
> every suspend/resume cycle longer than 2 seconds?
> 
> Unlike jiffies, ktime_get_boottime() advances during system suspend.  Since
> ice_ptp_suspend() stores the pre-suspend boottime in phc->update_time[0] and
> ice_ptp_resume() calls ice_ptp_reset_cached_phctime() ->
> ice_ptp_update_cached_phctime() while that timestamp is still set, delta
> includes the full suspend duration and triggers dev_warn().
> 
> [ ... ]
> 
>> +void ice_ptp_suspend(struct ice_pf *pf)
>> +{
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	if (!ice_pf_src_tmr_owned(pf))
>> +		return;
>> +
>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>> +	ice_ptp_update_cached_phctime(pf);
>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
>> +}
> 
> [Severity: High]
> Can ice_ptp_periodic_work() keep running after ice_ptp_suspend() and
> overwrite the pre-suspend PHC snapshot from PCI_D3hot?
> 
> ice_ptp_init_work() creates pf->ptp.kworker without KTW_FREEZABLE, so the
> PM freezer does not stop it.  ice_ptp_suspend() neither cancels pf->ptp.work
> nor changes pf->ptp.state from ICE_PTP_READY, allowing the worker to fire
> every 500 ms after control queues and interrupts are torn down and the
> device enters D3hot:
> 
> ice_suspend()                     ice_ptp_periodic_work()
>   ice_ptp_suspend()
>     save adapter->phc snapshot
>   ice_prepare_for_shutdown()
>   pci_set_power_state(PCI_D3hot)
>                                   ice_ptp_update_cached_phctime()
>                                     rd32(GLTSYN_TIME_L/H) -> ~0ULL
>                                     phc->cached_time[] = ~0ULL  <-- corrupts
> ice_resume()
>   ice_ptp_resume()
>     ns = phc->cached_time[0] + delta  <-- wraps to bogus time
> 
> The wrapped timestamp is then programmed into the PHC on resume, while
> ice_ptp_tspll_monitor() and ice_ptp_maybe_trigger_tx_interrupt() also issue
> SBQ/MMIO accesses against the suspended device.  Cancelling pf->ptp.work
> and transitioning pf->ptp.state out of ICE_PTP_READY in ice_ptp_suspend()
> would prevent this.
> 
> [ ... ]
> 
>> +	err = ice_ptp_init_time(hw, ns);
>> +	if (err)
>> +		dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resume, err %pe\n",
>> +			ERR_PTR(err));
>> +
>> +	ice_ptp_reset_cached_phctime(pf);
> 
> [Severity: Medium]
> Should ice_ptp_reset_cached_phctime() be skipped when ice_ptp_init_time()
> fails?
> 
> Unlike ice_ptp_settime64(), ice_ptp_adjtime(), and ice_ptp_rebuild_owner(),
> this unconditionally reads the uninitialized GLTSYN_TIME register into
> adapter->phc and stamps phc->update_time with the current boottime.  All
> PFs sharing the adapter then treat the uninitialized hardware clock as
> valid for Rx and Tx timestamp extension instead of discarding timestamps.
> Clearing phc->update_time on error instead would match the other init and
> rebuild error paths.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
>> index 3166055bc26af..fe9b604a8303e 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_txrx.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
>> @@ -963,6 +964,9 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
>>  		cached_ntu = xdp_ring->next_to_use;
>>  	}
>>  
>> +	hwts = rx_ring->ptp_rx &&
>> +		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
>> +
>>  	/* start the loop to process Rx packets bounded by 'budget' */
> 
> [Severity: Medium]
> Does calling ice_is_ptp_cached_time_valid() unconditionally at NAPI poll
> entry add avoidable overhead on empty, Tx-only, and pure XDP polls?
> 
> Because ice_napi_poll() shares a q_vector between Tx and Rx rings, every
> Tx-only completion interrupt, idle busy-poll iteration, and XDP poll that
> never reaches construct_skb now pays for the cross-PF adapter->phc latch
> read and ktime_get_coarse_boottime() whenever rx_ring->ptp_rx is enabled.
> The same happens in ice_clean_rx_irq_zc(), where hwts is only used on the
> rare XDP_PASS fallback.  Evaluating hwts lazily on first entry into
> construct_skb would avoid this overhead when no skb is built.

Fair. I can try to see about checking this lazily.

> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
>> index 19307086c238f..57441a03dc8a2 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> 
> [ ... ]
> 
>> @@ -512,6 +513,9 @@ static int ice_xdp_rx_hw_ts(const struct xdp_md *ctx, u64 *ts_ns)
>>  
>>  	rx_ring = libeth_xdp_buff_to_rq(xdp_ext, typeof(*rx_ring), xdp_rxq);
>>  
>> +	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
>> +		return -ENODATA;
>> +
>>  	*ts_ns = ice_ptp_get_rx_hwts(xdp_ext->desc,
>>  				     &rx_ring->pkt_ctx);
> 
> [Severity: Medium]
> Does ice_xdp_rx_hw_ts() perform the staleness check and seqcount_latch read
> twice per XDP packet?
> 
> Unlike the skb path, ice_xdp_rx_hw_ts() calls ice_is_ptp_cached_time_valid()
> on every packet before even checking ICE_PTP_TS_VALID, executing a
> seqcount_latch read loop (with smp_rmb()), ktime_get_coarse_boottime(), and
> ktime_ms_delta().  ice_ptp_get_rx_hwts() -> ice_ptp_extend_32b_ts() then
> immediately runs a second seqcount_latch read loop on adapter->phc for the
> same packet.  Checking ICE_PTP_TS_VALID first and reusing a poll-level
> validity flag or doing a single latch read would avoid the duplicate barrier
> and per-packet timekeeper access.
> 

Alternatively, we could remove this check like I had on v5 and live with
the fact that the path won't perform the full staleness check,
potentially extending timestamps incorrectly. I have no idea if its even
possible to perform the stale check at a higher level here.
