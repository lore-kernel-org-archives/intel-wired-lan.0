Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1283B606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YSNb1UMr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bpe05tta
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEE3040534;
	Mon, 21 Dec 2026 22:51:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HhZtEUJDT7eW; Mon, 21 Dec 2026 22:51:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DEE840540
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797893501;
	b=G1u+gyAD8iiQqEC34/H+v3EH0I+YiNiMIiYTL89Wf7JbWELkB6bv/+rsseYGTcjU91mU
	 91+4+C0Dtw6XCKf8ngF5tn8gj4bzrn2bH7FBVPXd9J9B9qkTm4xwDC5fNNBsQH8I1wC2E
	 6WlMP6/v2iStcQjacnIrFt1p426URGcVy/6ytM0tqF2JrzP9KbwFEmg0awkzJGqynmnP9
	 wrlxSaL1T63ppHeBfEj7kjIDgG0XgjmpizVHDoVac1ZMPNNCAaBlpb/db2oeWi5ZHiMVT
	 nm0BOsVM6p7X0nzqE96W8Aqg6iS7DYusnqkgMsxN8rGjjxPv21H0wB5BM/BpoOlT5gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797893501;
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
	bh=kdMdJrhg5a8gaGI/H4+nu7bip7xeR4lcvj+CqezXWXE=;
	b=HcbrAZhhXDvFljugZ4Ae5oFeDtU7rZCEXDvvuMaYcl2ebw/hMJt0b+3PxDYPqIMCsfDd
	 HcZjq3LCN7NRdfmUANwzCNaJ01N+OEAcqDJpSXAV4afTb0gpkcyxAy1sFI2lZLBHRgejj
	 EfuaI54TRZRgAtlWPtIa+Nc+ocoX5VWnwmqIOGYpfTD6K8h+40briVBsxwf0y4ziKYzLZ
	 5txeOCoZLUwxwxzrT1qE9+EPjAuwesLyg9cp28paxuWTuwvN5878YQPUYw/N1lDB7NTak
	 rhWgG85Y4d3N9Bqfw88IobUtejndy02kBGoAdJ4PWLdBNQE42b9ciD0cCvoO/XHDNVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797893501;
	bh=kdMdJrhg5a8gaGI/H4+nu7bip7xeR4lcvj+CqezXWXE=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YSNb1UMruGDqw5cF8kqt6Vs2BHgxh8ond7sMX1GTRmvcdiRk2a0Gftwzb9/C7xPzm
	 hpJhcgB7IJ5TrUrN+XY/YxxFukl9KQc3RK9cxISrmnq9bv37kasqyfMGVOXp21o9Fi
	 DZZ+1+ZtE+vC416Nq9rfQ7qAdZsgvbFp0PyfeG6e+fpv3gijocMjFkL+IceVMxOD8O
	 Koy3AY29y1mrrRzrrJ42lOgA0QCKWJCFxnp6BRt6h0gCOFXIDWAvbXhITHSI3KuShq
	 OuD845JvG1+jITKdCvCIqdYCtrVyBqPhtkmdG0qCNdn6io/QB5BRqF297143M3lrhp
	 DOLRPvXAITTaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DEE840540;
	Mon, 21 Dec 2026 22:51:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EE0A0330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 22:51:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DFA09400D7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 22:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id byLaLdhFWc1O for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 22:51:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CAE144008C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=emil.s.tantilov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Bpe05tta
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CAE144008C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 22:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797893499; x=1829429499;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=kdMdJrhg5a8gaGI/H4+nu7bip7xeR4lcvj+CqezXWXE=;
 b=Bpe05ttaOV77IqgMI3VihlH9AzTH3V8bKtbzOFya1yCO/5Nj8VQErbOV
 yI1K/0lRwYbhnfPljJbFYbmri0gar58xgGwvGYKUFnY1/vUnCKJalm0ps
 BUy9yZNJ773FjdNWXixl+sy9kwaSb1GOZXEyCAt4mLQz6ZCfqu/v3UScR
 yaMLBsSVmqxnBvSJbk7HVcXVz+wB2c3k1i18B7cNkp5/uD29mT6DGwrBt
 cU/XtZObnFTj1ik/Tq/mDGM31zthFa/ZWu+wZm93s0k6KKxwYcaDPVhGZ
 NTYsBTdVFG1g84nbICq862oaYyop1zEmSKQr4Knfl5gYprnUT3p7dmtzK g==;
X-CSE-ConnectionGUID: sKMp8Rd/T+aeK9QTeRyAEg==
X-CSE-MsgGUID: MrC8MAFnSzSx0QQ4WIyD7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6877581"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6877581"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 14:51:27 -0800
X-CSE-ConnectionGUID: qBIsGqbfSiiuUbJ8gG2cgQ==
X-CSE-MsgGUID: TnqV5+IRThm2aKgwAZRBxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19178790"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 14:51:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 14:51:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 14:51:26 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 14:51:26 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BL4SPRMB0036.namprd11.prod.outlook.com (2603:10b6:208:624::9)
 by LVXPR11MB9729.namprd11.prod.outlook.com (2603:10b6:408:387::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 22:51:24 +0000
Received: from BL4SPRMB0036.namprd11.prod.outlook.com
 ([fe80::dd0d:6ff4:8091:d853]) by BL4SPRMB0036.namprd11.prod.outlook.com
 ([fe80::dd0d:6ff4:8091:d853%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 22:51:24 +0000
Message-ID: <850df7f2-4692-48a5-9061-cfdbeaadb01c@intel.com>
Date: Mon, 21 Dec 2026 14:51:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: quiesce completion queue cleaners before
 the SW marker poll
To: <sashiko-reviews@lists.linux.dev>, <intel-wired-lan@lists.osuosl.org>
References: <20261218160855.38591-1-emil.s.tantilov@intel.com>
 <sashiko-outbox-278200@kernel.org>
Content-Language: en-US
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
In-Reply-To: <sashiko-outbox-278200@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0278.namprd03.prod.outlook.com
 (2603:10b6:303:b5::13) To BL4SPRMB0036.namprd11.prod.outlook.com
 (2603:10b6:208:624::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4SPRMB0036:EE_|LVXPR11MB9729:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f59cbfa-01b9-4614-f142-08df5fb4f0a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: AJmMWAiMaiQBbdeqcuQIJcCryigDYvABrnSwStmha3uyHcgm3lSDo3kJDAFgy/mQm+jE7oFdDKWDw9OAMdGVLVIZXw08BQ15+dBbsl8bX5HRHSObqyvqfO8q1X7e7bMumsgUx2wNlhRl4mkP9R9Lhb+P9IGnD9lg0IkkRENgxXWvhVJhUbP+8z59JcPuDN/wzrpfOXnSJ/ZemX4rdTCJnM62m1eOqj6NZW+qk6tyi9p8rT/0Lu/wzDG2mLWz9/m9JgNHa/y/+30sFlsjHIPzzMbWT41fNYWCjUsWNcSipqt2++6K/vx7qDDdzXkqnIIARbugdQChxlZsdScoftaswyUu9GqRqipIsf0FhONOeTwBhk4h/qMLyxwBwZe7mDE8N7nUuQkQdUaTNao99wTN3UMvyf+E5iB/PfnvCcQBdp27lwHaFA1QulF1XS8Pt8E3gbGRNMw6eWHQHRKMbuRJUp0qLfosQPxCvoY+LwInZ2HAxmPFPZlf/OV9suniJ9HSGTVyEDa3p45IYxalFyjGQmfc97g//lRslrCFAfrXAhGypZvMoHWWceIuZllG9yavK18REMOA6z4/V2Qc87BxHc22RvvX5uUKlksYlXe373dUscPD18iLVhgsbyKYELTRCq8W3cXf55WrB+hvBgGpuxDetgALbag74c2qr6/JZys=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL4SPRMB0036.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDVGVmhpaW1GRFQyS21pRDViTVlRcFVmQW9OSlpSVm1WeW9aSW5YZHpaNlBs?=
 =?utf-8?B?eitLU0VNZ1kvYUwrR3JReGxkVytaUWpNRld5Y1RGQVQwM2tVbXk2cTEyRjVl?=
 =?utf-8?B?T1k3UURDWURXcGdza2FTdUdaWFRKVXdnSkY5WVdJSm9kZ0RJR2ZCem1aaTNa?=
 =?utf-8?B?RWZOaUE3MGs1Z1NEbGI2Sy9YQUp5OGplcE44YzVFemw3YmtnRE4yMURmZ0x3?=
 =?utf-8?B?Uy90ekhIV3dQS1FlUzFHblRVNU1WU1NrREo2T01HYXoxbUNpbUQwYnlFQVdu?=
 =?utf-8?B?dTgvYzZWbkY1V3A4V0x1S3BpYitiUFMyenVOS0tlRUJRKzB1M3dtMno3aStQ?=
 =?utf-8?B?NmpKekRlWERnYlpBVjY0cjBHYmUyZkpmUTNXYjlFMFB0aTE4UkdneWRWVCtl?=
 =?utf-8?B?TEpCZFdlVWI2U3pyK0JlV3VXWjF1am9vbk45QUtjMjdLME5henFJNEpnQmxE?=
 =?utf-8?B?ZU03d202Y3lZaUtTdHNGY0tjQkg4cFRwc3NUUjcvSjJ5UkJEQ25yamJhTDFW?=
 =?utf-8?B?NE1ua3E4dWRFeFhTVWN4TnZYVGVTVnIwNVFSM3NIOTBTWXVLamtTZFFEd0RB?=
 =?utf-8?B?UkVMWUpkZVJTVlMvSGZ5WFd3cWlDVEMvZ095cTNCRUJzUHpLZVpobElOSG85?=
 =?utf-8?B?eWFHYjY4UUJxUy9Bdml3dmNuSjlYT0gwZEo2dktYaTZxK1k0eVp5RGR0eXls?=
 =?utf-8?B?dklHbnNjQjdjU1I0bHhkSGJTQWhNMGZQOGFXTW1RbDR5eURhTksxaCtzOS81?=
 =?utf-8?B?Q1FEWU1JUWNJZEtNYkVabWM0bE1mL1hSaDUvS2ZINjFCZm16dFVwQWpVbzhl?=
 =?utf-8?B?cThEMzJqZGFvZGIrY2pvY2NrNE01VTlhUzFRRnJPUG15bUVYRHVnUGNSQnN3?=
 =?utf-8?B?aWdBNnJ3VE0yVElxNzhodVdZd0Y0ODVEUGNkMkQzblJPK3haZG5tem56NzRE?=
 =?utf-8?B?TDFoUmpLVzNxbEYxOFB4UjNxTTJCVG1xTUpMbGNXREFVT0liYUJKejNaVHIy?=
 =?utf-8?B?QThsN2NLUnFicld2dkQyazB4ZVBVYTM3cUlVZUVzdk5rTEZzT0U4WEpCOUc2?=
 =?utf-8?B?c2VPZW5iMnYzOHdPNkVXR1RTS1hkWmk2UlhYVnltNDRsZ3F0bENCajdpZWJV?=
 =?utf-8?B?R2t2QnptRklNYWVoc2JkTDQxakczYnB1Q0Y3anFKN2thOHRBVm1hSi9uaVcx?=
 =?utf-8?B?ekR2dERRYlFVNUVPNWQ2c0xNYUdTQ0pzY2NpbHc2R0RpQy93ck9BVXJGM0NC?=
 =?utf-8?B?TS85L1RZaU5iWVc5eFI0Z0h2ZThMZ0VKUXhRaGNmRytEYlMvVEExcTh2UHFl?=
 =?utf-8?B?WVZJOW0vT3NuTFR6Mi9USG44L0YyMk05NDM0TVpnRlgxYlhOdDlRU3VqTXdz?=
 =?utf-8?B?OHkzdWFqcWxtWklHbkxKZ2xxci8wbm9RWm1yY1FFYWI5cDdqK3MzNWFoOXFs?=
 =?utf-8?B?Zk10dzFXZTFCOUE4azNqbjRpWEh5a1FXSWdrNGEvNXI1cUxYRkRjQVNCbytZ?=
 =?utf-8?B?TUl2UHJIY2wxYTdQaW14a2syaUhvcUlkZW1SeXl0OW50Um4vWG5kN0JQMW1n?=
 =?utf-8?B?Q3pRV2ZuN2JIYXlSUEI4VnBoY294SnJiM25iRy8rbElxZHNnd3c2ZHFocmds?=
 =?utf-8?B?YVE0eDlCQ1lMdTRicVZGOGY0dVczamFaVG05c2RxZFIyVzM3TlNTY3cvdUVa?=
 =?utf-8?B?azd3em9KMFpIc0Z2RzArOVRTQzQ4YWdzRzRNVE5RWnZ1aHk3R3FDUjhhOVYv?=
 =?utf-8?B?b05GYmhNRW53bWdHWFRjdXVmVXdZbURsNitGOU9EOHI4aWVzbFozWGFuVnFP?=
 =?utf-8?B?YzVIbkt2UWdDdHlrWDl1Y0wwT3N1K3gwd0JlQlBWYnk1V0wyMnVEUUZtQzRK?=
 =?utf-8?B?cXVPNU14WnExeWNBNGd1OURNU2VWOFRwK1hhSnFWelIyWTFmRktsaFdzclo3?=
 =?utf-8?B?V1o0U0l4RUNkbWFaY0JGSzFyOVNOeXBTLytOWldiRURCT2JWZXZRZkYrRUMy?=
 =?utf-8?B?OWg2N01xYlVJcGZlMWlXYzBnQnNqcjFKNHc4U2JTaXhyRUZ4M1lTbXVGcWdF?=
 =?utf-8?B?a2o2VWkvRkJ3MmFjbTZlNVhQNVR4VmVpRnVnTjEwNFV4RzUvM1NFS3ZWcnJw?=
 =?utf-8?B?SnpRZVdaS2RPeW9WSE9FRXJzbEhTS05NbjFnV2xpNWluVDE4d3RhcUJQRzVp?=
 =?utf-8?B?c1E4c0tHUlkwZDVYOTVpQk15RnBEaWh0Y3A5OVZOUUp4ZVl1Y1picGNGNnJJ?=
 =?utf-8?B?Vmc5VWJ5TVFyU1hUZnVUSG1OYVBwL0g1TmlyMHlpSWFhUXozcXlCaWo0aXNR?=
 =?utf-8?B?MUovZGZHekgzQkRjU2JjOHE1TXNCWTRWcEFqTVE4Y2JIWis1MVlxc1AxSG5H?=
 =?utf-8?Q?OFPsrh4gONc1FOUU=3D?=
X-Exchange-RoutingPolicyChecked: jRFdz4HSjQw6n2Bg3nJ/WC77Q5mkAwX038iJuK5lEO2zE9Cj5u3vVVh6YwDB4P0ouqDeeWq7DrxSXlZYyEo561hR0OjSZ83dO2hemkRBYgWZQQQt1QisxllOQIoS3LCbDyQ9CBQ6ZsH/K3ICzrzt7ifP90RshcMHBGpahHD8qQiIAZVpbsCjLDUKlXsaPNUvVK+lDwn4MJJIeqJmCPch1LXBAQ7+TLo/jjj38/XFRu8BEuAGnwpd7QkjOiF6pW/pmhSUih9hQmnFnSJMM7+O2QefOFascOIRImW4pt2+CCP1vB5IJV+bUEmbqKel7Eel++OdHJ8m58ByIa9j44ZjGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f59cbfa-01b9-4614-f142-08df5fb4f0a1
X-MS-Exchange-CrossTenant-AuthSource: BL4SPRMB0036.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 22:51:24.6675 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FGgV66tvqqqjW5+KvJlkaUBVlYkXMoRUGBcssqf7QrVRnfMTls7sypCGX0j2RK6h970ZqQmkddKuxrlHkTXGp97H0zXKfsmfAAudqI8tuxw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9729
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 8:45 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] idpf: early IDPF_VPORT_UP clear races idpf_set_rx_mode() on
>    soft reset
> - [Medium] idpf: napi_disable() before dyn_ctl zero races NAPI poll tail
>    re-arm
> - [Medium] idpf: idpf_xdpsqs_quiesce() skipped if XDP detached during
>    remove
> --
> 
> commit afa52c9cdec95210a18ebae309bc799ecd00dc39
> Author: Emil Tantilov <emil.s.tantilov@intel.com>
> 
> idpf: quiesce completion queue cleaners before the SW marker poll
> 
> This commit introduces idpf_vport_intr_dis() and idpf_xdpsqs_quiesce() to
> disable NAPI, mask vector interrupts, disable DIM, and stop XDPSQ cleanup
> timers before sending DISABLE_QUEUES in idpf_vport_stop(), the
> idpf_vport_open() unwind, and idpf_qp_disable().  It also clears
> IDPF_VPORT_UP at the start of idpf_vport_stop() and checks it in
> idpf_xdp_xmit().
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
>> index f0ebc0f186204..0332ffd41d5ac 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
>> @@ -1017,8 +1017,13 @@ static void idpf_vport_stop(struct idpf_vport *vport, bool rtnl)
>>   	if (!test_bit(IDPF_VPORT_UP, np->state))
>>   		goto unlock;
>>   
>> +	/* Link events and ndo_xdp_xmit() now see the vport as down */
>> +	clear_bit(IDPF_VPORT_UP, np->state);
>>   	netif_carrier_off(vport->netdev);
>>   	netif_tx_disable(vport->netdev);
>> +	/* The SW marker poll in DISABLE_QUEUES must not race other cleaners */
>> +	idpf_vport_intr_dis(rsrc);
>> +	idpf_xdpsqs_quiesce(vport);
>>   
>>   	chunks = &adapter->vport_config[vport->idx]->qid_reg_info;
> 
> [Severity: Medium]
> Can clearing IDPF_VPORT_UP here leak hardware MAC filters during a soft
> reset?
> 
> During idpf_initiate_soft_reset(), IFF_UP remains set, so __dev_mc_del()
> can invoke idpf_set_rx_mode() under netif_addr_lock_bh() without
> rtnl_lock or vport_ctrl_lock while idpf_vport_stop() is running:
> 
> CPU0 (soft reset)                 CPU1 (multicast del)
> idpf_initiate_soft_reset()
>    idpf_vport_stop()
>      clear_bit(IDPF_VPORT_UP, ...)
>                                    __dev_mc_del()
>                                      ... -> idpf_del_mac_filter()
>                                        IDPF_VPORT_UP clear, skip HW del
>                                        __idpf_del_mac_filter()
>      idpf_remove_features()
>        idpf_remove_mac_filters()   <-- entry gone, filter leaked in HW
> 
> Because idpf_del_mac_filter() skips the virtchnl delete when
> IDPF_VPORT_UP is clear but still removes the entry from mac_filter_list,
> idpf_remove_mac_filters() never deletes it from hardware and the soft
> reset reopens the same vport with the filter leaked.  A concurrent
> idpf_add_mac_filter() in the same window inserts an entry without
> programming hardware, so idpf_remove_mac_filters() then sends a spurious
> VIRTCHNL2_OP_DEL_MAC_ADDR for it.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> index e3a68b4e97d59..7b4c5d00d46c1 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> 
> [ ... ]
> 
>> @@ -4271,17 +4280,31 @@ static void idpf_vport_intr_dis_dim_all(struct idpf_q_vec_rsrc *rsrc)
>>   	}
>>   }
>>   
>> +/**
>> + * idpf_vport_intr_dis - Disable NAPI, the interrupts and DIM of the vport
>> + * @rsrc: pointer to queue and vector resources
>> + */
>> +void idpf_vport_intr_dis(struct idpf_q_vec_rsrc *rsrc)
>> +{
>> +	idpf_vport_intr_napi_dis_all(rsrc);
>> +
>> +	for (u16 v_idx = 0; v_idx < rsrc->num_q_vectors; v_idx++)
>> +		writel(0, rsrc->q_vectors[v_idx].intr_reg.dyn_ctl);
>> +
>> +	idpf_vport_intr_dis_dim_all(rsrc);
>> +}
> 
> [Severity: Medium]
> Can a NAPI poll tail still overwrite writel(0, ...dyn_ctl) and re-arm
> the vector interrupt after idpf_vport_intr_napi_dis_all() returns?
> 
> napi_complete_done() clears NAPIF_STATE_SCHED before returning to
> idpf_vport_splitq_napi_poll() (and idpf_vport_singleq_napi_poll()),
> which then calls idpf_vport_intr_update_itr_ena_irq() or
> idpf_vport_intr_set_wb_on_itr():
> 
> CPU0 (vport stop / qp disable)    CPU1 (NAPI poll)
>                                    idpf_vport_splitq_napi_poll()
>                                      napi_complete_done()
>                                        clears NAPIF_STATE_SCHED
> napi_disable() returns
> writel(0, ...dyn_ctl)
>                                      idpf_vport_intr_update_itr_ena_irq()
>                                        idpf_net_dim()
>                                        writel(intval, ...dyn_ctl)
>                                          <-- re-arms vector interrupt
> 
> Because idpf_net_dim() runs across all queues before the register write,
> the poll tail can re-enable the vector interrupt (and set
> dyn_ctl_swint_trig_m) during DISABLE_QUEUES.  idpf_qp_disable() has the
> same napi_disable() before writel(0, dyn_ctl) ordering, and never calls
> idpf_vport_intr_deinit() afterward.  Waiting for in-flight poll tails
> with synchronize_net() before zeroing dyn_ctl would prevent this race.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
>> index cbccd45467681..fc206909cd92f 100644
>> --- a/drivers/net/ethernet/intel/idpf/xdp.c
>> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
>> @@ -228,6 +228,32 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
>>   	}
>>   }
>>   
>> +/**
>> + * idpf_xdpsqs_quiesce - stop the cleaners of the XDPSQs before disabling them
>> + * @vport: vport whose XDPSQs are about to be disabled
>> + *
>> + * Must be called with IDPF_VPORT_UP clear and NAPI disabled, so that neither
>> + * ndo_xdp_xmit() nor XDP_TX can queue the cleanup timers again.
>> + */
>> +void idpf_xdpsqs_quiesce(const struct idpf_vport *vport)
>> +{
>> +	u32 sqs;
>> +
>> +	if (!idpf_xdp_enabled(vport))
>> +		return;
>> +
>> +	/* Wait for ndo_xdp_xmit() calls that saw the vport up */
>> +	synchronize_net();
>> +
>> +	sqs = vport->dflt_qv_rsrc.xdp_txq_offset;
>> +	for (u32 i = sqs; i < vport->num_txq; i++) {
>> +		struct idpf_tx_queue *xdpsq = vport->txqs[i];
>> +
>> +		if (idpf_queue_has(XDP, xdpsq))
>> +			libeth_xdpsq_deinit_timer(xdpsq->timer);
>> +	}
>> +}
> 
> [Severity: Medium]
> Can idpf_xdpsqs_quiesce() be skipped if an XDP program is detached while
> device removal or shutdown is in progress?
> 
> idpf_remove() and idpf_shutdown() set IDPF_REMOVE_IN_PROG before
> acquiring rtnl_lock or vport_ctrl_lock:
> 
> CPU0 (remove / shutdown)          CPU1 (XDP detach)
> idpf_remove()
>    set_bit(IDPF_REMOVE_IN_PROG, ...)
>                                    idpf_xdp_setup_prog(..., NULL)
>                                      sees IDPF_REMOVE_IN_PROG
>                                      vport->xdp_prog = NULL
>                                      returns without teardown
>    ... -> idpf_vport_stop()
>      idpf_xdpsqs_quiesce()
>        !idpf_xdp_enabled(vport)    <-- returns early, timers stay live
> 
> With vport->xdp_prog cleared while vport->num_xdp_txq is still non-zero,
> idpf_xdpsqs_quiesce() skips synchronize_net() and timer cancellation, so
> in-flight ndo_xdp_xmit() and XDPSQ timers can still race the SW marker
> poll in idpf_send_disable_queues_msg().  idpf_xdpsqs_put() then returns
> early on the same check, leaking each xdpsq->timer and skipping
> libeth_xdpsq_put().  Checking vport->num_xdp_txq instead of
> idpf_xdp_enabled(vport) in both helpers would avoid this.
> 

All appear valid. Will address in v2.

pr-bot: cr

Thanks,
Emil

