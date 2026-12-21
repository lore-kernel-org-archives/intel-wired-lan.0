Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3C4606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WU9nrKkC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMPvaZf/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F31F605E5;
	Mon, 21 Dec 2026 14:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5VLgNbraZxeg; Mon, 21 Dec 2026 14:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A98116061A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861873;
	b=jfnD3ynwts2IMk9kjcgepHfmVjNWPZKZjm+RJQ6Ov5oMLl0OApXcZQNrgy5jaz/FJSVP
	 3Bb1gPT416AcxoKSEUapG9uEoO+wco49Om/6ZnnkbPBobUT7qcBo3EaAdPt9Fa7mb2cyE
	 gKwjNWn5pj8i7B3btqXly8W4I8uNdtO5IpV94A5PIwY2bTrlA27T4ih49YvM9/WQAw5wX
	 ebJKgRsZa5ShmK52U+/Wc/G6N8mzSnhUfneTY0PGCmCiQPIk4S34vsXeHPHKzbE4p53+y
	 9TrId8GwepvWDRbSdCOcRX2VscUEdsViLKxtdcEfbhFp/DTzKKCLdMnfQPgLo7DEPlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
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
	bh=rim6f339x81LxrbKywX6JSPp8M572DUgRRQ1Jtpu2xE=;
	b=rikAqz0I2w0GjZED60g9EqQ3QUaLu2BK1NN1DRwOLVproBQPOSX/MFlfy7elrKH6YPCU
	 rCGpweavnF2BrovhOC9WvzqzPdfbEEtYdoKNdO6ZvHmIvQaLd/k9Ol4nZmpO8P2Lz2Xq9
	 77gYHj9QLQ6adWaeo2pr0DySegPewnCCx8a9X6yzPXCmlF71nObubKQwZSX+BdJEW5zRz
	 uZoK4qFs8ZV/a9j1h8Odwsqbs4BwwmZcEFM17PSEzQgBkfyIdx25PiSm2lixmfaC4f2h2
	 wf5C1mTm0SCil5Qic8yWxEfkR1jvUsyknBW5SyTijB652tJkEvgoKkU6BgbM54RvL5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861873;
	bh=rim6f339x81LxrbKywX6JSPp8M572DUgRRQ1Jtpu2xE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WU9nrKkCsyh9a72G9Xe3MXhbVO1NGit2UkTIjKhCdhvi3nqjcxH+XsPp78vvR4Dx9
	 vOy7pVDL5fk3FEQayWhHOcSvpUMXeOo2NEzU+W1dXRCfsJDtPmW5Axr7nVr0AMAg8Y
	 luB4LcEMFQV89Or/hgd04WWI5DmsTAIrSRM9aA53QYgnjk5l7PvoXVkduavV+jPXZh
	 JMQ+CJaFkkMcU1aD1h4EA4XynNF1CTOdSGFcm/CL35K77FYHN6+QNHC+k0XwVYoEVE
	 Z1nxtHpMEU1zER2JG75cHyENEz7KZub8hQNxwsvxa9xldZJa4+m7c6ZZA/Ednm/LKQ
	 ccVZNT/Tg7Wkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A98116061A;
	Mon, 21 Dec 2026 14:04:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B62A330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:04:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D33C40103
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:04:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0WLo3DOXHp4g for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:04:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D8C040120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=dMPvaZf/
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D8C040120
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797861872; x=1829397872;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rim6f339x81LxrbKywX6JSPp8M572DUgRRQ1Jtpu2xE=;
 b=dMPvaZf/JijDLPLqF/VDV9QxoxVmyRaGuJdQNjDnCFn7Be2ebfMD+J5P
 /aSDud+lSebI+g9jZ7SklJGCqcw8lrtb6n/RaN1JxoVVvkB7kdAv1YU+q
 L5I5rtfGR12f8B9X5e7zEKKXCwCBxXpxsjQSveD7CtYh71p6sikJexFRm
 8ZDFilgWnBwpSVbPr4SwIBAW/kLRdjIq9buULY0+AmUoMZ6kslPBVn+W3
 fmuGjqlaOBDoH9SRpM8VGiIByBUQgF1RERoEqP2whJxyOmy+jYgTSkEW8
 tVCkCQobfUtjlIY6qswPluzh49cUfwuGTc8aEdQGgqtAVS49yo8ncoaUs A==;
X-CSE-ConnectionGUID: mwYU8ZmlTVOKZUKR3QE8Vg==
X-CSE-MsgGUID: 18OvabjUQBenXySc8PyXwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6871709"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6871709"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:04:30 -0800
X-CSE-ConnectionGUID: rYSlyL77QMGyD+L+Rke5hA==
X-CSE-MsgGUID: w0l/pYmGRoy5M7YplSnikg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18654463"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:04:29 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:04:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:04:29 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:04:28 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by CH0PR11MB5266.namprd11.prod.outlook.com (2603:10b6:610:e1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 14:04:26 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 14:04:26 +0000
Message-ID: <d73350f9-e700-4940-92e5-ecff23017de2@intel.com>
Date: Mon, 21 Dec 2026 15:02:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 2/5] idpf: fix stale Tx queue array pointer after
 soft reset
To: Konstantin Ilichev <konstantin.ilichev@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <przemyslaw.korba@intel.com>,
 <aleksandr.loktionov@intel.com>, <samuel.salin@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-3-konstantin.ilichev@intel.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261219002359.3255522-3-konstantin.ilichev@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|CH0PR11MB5266:EE_
X-MS-Office365-Filtering-Correlation-Id: d5d34544-1b78-474d-3dd2-08df5f6b5245
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: dYdrYoTiNhf8xkyatHcGTvB5Fke/x+qsHZEkCgkL+eVHES6PqSUhtvrhWNMA7TfREtBSjIRLQpXxCr51skHm7t6XISdDlhvwfPyFVdOz+u86F9Ggfioz7aXK5wRI1T2Gh7V/hvaAy56iTeIr0I96pfv0ZtRrZTvHSm9eJhTT7G1ErW/j9GDqPmGgXXvE38ACgbvQ+K2AY0ai85Vm7HuqiVhW/FhKC2fPPF6p8ILsM0yHVT9jHodJ2kH+WlB0edbOHlteaPlqrRrVnqZUlA/RSUeW9lSkPptDmYQpC1soSfyzhSchPcCOoVU7MDF5tQJQvqn2DwdrR1gmwRQY+YQcmnKu+AkYWXQcPk3CZVENUFy4Uq/GyF4gy93T3A0s+h6aMEV0ElFegxWv/2zFKqL7F5JhCEEdrGswFtjwaBITID1BqJ5bNTL9SUr7oJkCUKfavvUnPGsXto/Zg+IT0W4jHQykKrU/CyDyxgK9+o2NNh315p4XLGsSLkv7bOi1mdGRrP/ZMrNmvewLzJPHvYfv8q4eurTsm5pCXOeY22hueX03wRtV5Msdu548jUWxIsdaGtLkPndM0HaDMSwZPZg3p9qXyXdHVGeBx6X/od/z1iP7sI3iH5wHYV23ojoyDxeyKS+feXHEpcd/MVZQadL/hthjjtb4QZ6x7y3XXZJL6Pg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REVEay80SXlkM29ieTQ4R0dad3JLQk5XaW1yeTA0SWhLL1djcXY4RjhJY0VD?=
 =?utf-8?B?VVFpd0RocXo2bVM0VTFaeGZvNWQreWVseEpoTXlkU3p5WjBtTWhpL2VubUJl?=
 =?utf-8?B?aVQ0UFRicEZCcjdKQVR6ZEdqeUdsRE80d2pSdHZlK0JCdmg2ZG10OENDQ0Vi?=
 =?utf-8?B?VnZTVGcveVREZTEyT3M0QjJVdkgzSXFGTUZGZGI3bUFjQXhVL1phVmxNVExl?=
 =?utf-8?B?WlJiWHVsN09tZTZLTmJjb284TzNpOVNMR1JxQjNaZmRDRVpjWmp1R2RyN3gv?=
 =?utf-8?B?UzRHZFBDOW5qVHpyN1dYVTVrM0ljNTVjRm5QUUxaUU1lMHUwRng1R1dKMHR5?=
 =?utf-8?B?TDJXY3ZqbkdON0FXeHM0cFhHRDF4MjNkaDVSNGRqMGtvZDFVaDVTNnAybkEr?=
 =?utf-8?B?ZEZjdnYxWVZBMUo4OGdHYlRyS21jcEcyc0ZZRGJOQ1lEZ3Z6MkRWMG9Mc1U2?=
 =?utf-8?B?azRJYlltOUxBTzVGUHNBTEc0bzA2U0NuaGxYa0xnYTR3NVB2c1BsbkJTcmU5?=
 =?utf-8?B?eVVYMk01aVlvYW9GVFJlb242Y0J4Z3ovYS9Iay9sQ2RwWGx6dFlKZnpvdEFD?=
 =?utf-8?B?Z3kvVC9pNENKVkJCdkxhb2xZeUxLYTJpYXNjaHI5K203WGpybWlYRHRvVDhv?=
 =?utf-8?B?NjVpZjNlYkR3cFIrMXk4WkV0cXFHdjcySnYzMjlRdnd0djJjZkhOR3FaaWFL?=
 =?utf-8?B?WllPL29EaTgrZ2VtdHI4REJ4cjZVRlh1Znk0cHk2NkttTWdBbTFsZk82TGRu?=
 =?utf-8?B?Z1ZCQ2xJM2doaTl6MHRLRG03YjlZRko0UFJxU29nYW9KMTZ0NVplSTNHMytB?=
 =?utf-8?B?U1ZsU1FoWk1URzJ2cjFQK0prbUg5VGtaeHRXdmRpMDdabGZFWUxWOFRpOVFF?=
 =?utf-8?B?YXRTUGQvR3NrZVN2WmR1aGF4Y0EwUEZRcDlxRHFTQ3piV1JRVHp6OFhPQkNU?=
 =?utf-8?B?TkdZNWV1bHYzL3lXakhyVjFGRGRSNTI1OTVkaDhPR1hpQjdrUFZJdmlTdFhX?=
 =?utf-8?B?TVkzbkhEaHdHZ1gvQldrNmZrTlNBSEpuUE1MN2d2TUtRZVFRZzlnQjNvbHRE?=
 =?utf-8?B?SGpDb2w0eGJ3OTRZcWtZMGFWYnk5YkhlcythZEs2NHFLUHc5YUVOdWlUTWEz?=
 =?utf-8?B?Y3hRYmI2NkVucVp5K1psVzIydHQ5d1VLK24weWNiQnlLVlhicGdYTEJFYzhX?=
 =?utf-8?B?QmpRd1RtNUI2a1Rqc1FDWnFSV21Fak0wRTlmSFFKZk5kOHQ5UmJ4aE9XamJs?=
 =?utf-8?B?ZjNXZzlGdG93QUYvS3dLd2tTQVFkd3JCUkFWcVV3UTVmTlR6R2lpaVJZc0lH?=
 =?utf-8?B?Snk4QUtPeWRYbERaM21RcnRBU2FRZTIvdGg5N29Way9adGVZdFRNeUlFa2Fp?=
 =?utf-8?B?NzdGZTFWc0VZVGxlVWtza1RHOVNLeDI2M2FUWXRReVpZN28vWGY3MkRWWFpN?=
 =?utf-8?B?ODVCR1lDWTg1MkthOGFsUXA3dVdCRU92dnY0UWRvU1FQaTQxNXUvekp0eGsz?=
 =?utf-8?B?aFlvMXVQUzRVNi9CdjZCS0ZwY1gra0RGYkFFTlVjMmZoUGttV3Bsdk5MMHRE?=
 =?utf-8?B?aS96UGNsVVNRRmhFM1RLNWR4b3gweVNVaGZzWVlGRjgzbnRMOEszd0pLejcz?=
 =?utf-8?B?UDczWkorVy9ESTkzY0IrQjFSNWMrZjRNcEw4cWgzRmE1cVJuaWljS20zZjVk?=
 =?utf-8?B?RlkrQjlyUldYWEFLTlN1NGIwZGNCS3gxeXNwc29BblJxR1lwdkFuUmlYYUpk?=
 =?utf-8?B?ZnJCcGRkYmZ1OXZESGxackJxSHNseUNTdzNRa0ZTWVJBQzFoeWFDSXJ3eE0v?=
 =?utf-8?B?cXJIbzlUNDQwSXJ4QU9CUDh6VVRoRFd2Sks5bVlPdlEwVWNmZ2t5ZkpvdHpU?=
 =?utf-8?B?YXd1MXl2Ylo1NUZJYkZKMFRlTDRjbVJBZi8wdzNveXNHRkZZWElEZEZQWDJ2?=
 =?utf-8?B?a3pkQi9CNm9uNWZiODR1Y3YzL3FDeWVJdTg2OVpqaUc0aFVGaS8xYmdJZ1N4?=
 =?utf-8?B?OWJ1RTltaGlIQnd1RU04OFZZR1Bobk55QlN6aHE5Nno3d0RmcVVUanphSGRN?=
 =?utf-8?B?M0tkZFdYc3Y4c0c2a1ZDTjJLOWRMODRRQ3lQSDR0NU00aktLUndIRHk0ZlZx?=
 =?utf-8?B?d1B2dEJVcnNGcEdGVmlpYU1JZEl5NVh1ZmZQUzlHOUplc2pHRjA5Yy94ZFpE?=
 =?utf-8?B?QTVLVE9UdmtwSTQvaG14SWEyVzNqb0dIZUJhS0FMemljUDNhWTRrbjg5TmQz?=
 =?utf-8?B?VVZkOXhwUkpyZk0yMTZ1azQ4L2VHKzdZWGpyUEU2aEMxd3A3cHpsVXpCNHJm?=
 =?utf-8?B?S2NEVkJOVnhaRzlmMWpKVUFwZldsY1FVV2lTWE1taTV1aVZEOWRLcTRPTzNB?=
 =?utf-8?Q?J2DhPmeCuZu1QECA=3D?=
X-Exchange-RoutingPolicyChecked: aPrt9+T7DR8CMiGUVKJW6OK3z9LwY0eH6M6VwdNtZ9XY+qGz3hsFaljhqqPn1c/59eiIg7WQ8IrE8bcvhxOxNOORYzzxI2ax3e7Zc8g6RaZWFRAY7O68Clo8t9VWRLMCBUU6qMnjcaJd70IDKKrV2+npZQeqjjzCktNzlO1RnQp91dtrH1SHsFGeXylezk66+SS0QSjmkBBq4HypOTkg53wLiecufD2GQOsQGWVyKqS+eu/0OSqFKsRll6UsFHbdJJFEXeLs9SkIYoe6xrxt5bDcWiW9ZrXdGXahF0ounO77DjU3od9K2oMTYWm5zW6MUsrpJJpmqqkjEgmid5fUqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5d34544-1b78-474d-3dd2-08df5f6b5245
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:04:26.0086 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +umveQ9d3sEsCsEEt04KdYwJnNjaCEm4q5HtA7UAFimktRdtOHDTocZmO2LXRktXRVV5hsWLilhhpWy4w0ETxD1cBZUcsdLkWuVBoaLfIsY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5266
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konstantin Ilichev <konstantin.ilichev@intel.com>
Date: Sat, 19 Dec 2026 01:23:56 +0100

> When resetting an up vport, idpf_initiate_soft_reset() copies the
> vport before idpf_vport_stop() frees its Tx queue pointer array.
> The copy retains the freed pointer, which is then copied back to
> the original vport.
> 
> If queue group allocation fails during reopen, before a new Tx queue
> array is allocated, cleanup operates on the stale pointer. This can
> result in a double free or, with XDP enabled, a use-after-free in
> idpf_xdpsqs_put().
> 
> Clear the pointer in the copy after stopping the vport. Also skip
> XDP queue cleanup when the array is NULL. This prevents a NULL
> dereference if allocation fails before the array is available,
> including when allocation of the array itself fails.
> 
> The issue was identified by GitHub Copilot through AI-assisted
> static code analysis. It has not been observed on hardware, and
> the fix has not been tested on real hardware.
> 
> Fixes: f01032a2ca09 ("idpf: fix memory leaks and crashes while performing a soft reset")
> Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
> Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c | 5 +++--
>  drivers/net/ethernet/intel/idpf/xdp.c      | 2 +-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> index f0ebc0f18620..c0fbf5789fff 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -2104,10 +2104,11 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
>  		set_bit(IDPF_VPORT_DEL_QUEUES, vport->flags);
>  		idpf_vport_stop(vport, false);
>  
> -		/* Drop the stale pointer in the clone, as rxq_grps was freed
> -		 * by idpf_vport_stop().
> +		/* Drop the stale rxq_grps and txqs pointers from the clone,
> +		 * as they were freed by idpf_vport_stop().
>  		 */
>  		new_rsrc->rxq_grps = NULL;
> +		new_vport->txqs = NULL;
>  	}
>  
>  	err = idpf_send_add_queues_msg(adapter, vport_config, new_rsrc,
> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
> index cbccd4546768..bd342de35c2e 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
> @@ -207,7 +207,7 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
>  	struct net_device *dev;
>  	u32 sqs;
>  
> -	if (!idpf_xdp_enabled(vport))
> +	if (!idpf_xdp_enabled(vport) || !vport->txqs)

How is this possible?

>  		return;
>  
>  	dev = vport->netdev;

Thanks,
Olek
