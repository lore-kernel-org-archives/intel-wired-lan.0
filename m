Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00CD606A320
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 00:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GNm6IljX;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k0uIBFiX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACB7D40E28;
	Thu, 17 Dec 2026 00:30:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CX0RzbJ-vzsc; Thu, 17 Dec 2026 00:30:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E375A40E05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797467412;
	b=l4xSUGhCIxc3Jl8e/7APWR7tHVH5njvL2cP3/WZhbsrAC2FoyhnJsRcsUYHSKqvFdYaB
	 jaU1M8kUyu3fjP8QsCowHpkt0AJNvTVWmHHwYRzb7QWfGZqwwGaPmt9XNN/9WM8jAlmDn
	 NSaHycxUsIzgxiLQYIolfoJV9yS67xi/DmxJWIP6cpW5QNER5ZnnOS9XMPS81xS5o+E8K
	 c1SBUmPqvYVOpKU9mPbAthuJUh1nmiQPiLGtLfGP/UN+gbaagxgs0SHuso13b1N272N5s
	 LS5cSHxmdXT7rQQV7t0oGv1Fw3PCtw7o7CzSFsPvrnXuIsgVVOnl058dcorN7YMUqbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797467412;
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
	bh=2URDIUb8PlV5yj8VNPJWAyZWfFCBKflCHaensO1B6KY=;
	b=Gnt9hIXmBz4nNUWZDaHQ04jO2gIDeRBq/x5dHBez4hZZL0RxUzLtGl5UnzFyt45eqNxY
	 eMyG7DsUdQKMgEd+zRsLGS/uqcYwj9CtGgxsWVXzh6AGRLFhglnoNh3ob1MWuQ9dC+Ekr
	 cYV4UERjYyat5ylCk4anq5TxHeo5v10qE6l7n12bQjOVsoKuNWQJFq+RW7iY9CVYXukwx
	 3+Q18tGzCO3JmQ1aSKVkUX2WcVNqobH9kIm1At8Z1ers0rvfVyrDFcQTJU1LVTYTfvcdS
	 RZn1MNBy2yG3GF9doCWusR6B3NwYLzJ4DyUjPYJIVn8QjL20qh9YaMjlpzUFse7QpvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k0uIBFiX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797467411;
	bh=2URDIUb8PlV5yj8VNPJWAyZWfFCBKflCHaensO1B6KY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GNm6IljXblL/zmt/VGO4UGEc8B/dIPO4ZZGJNA3mk6mXw9ISr+O8Tu/F8KiZfDvGm
	 KnTsCifvy9KGrYrQPVOhsOdQLLgxFL6rzTR2G/kMCqMF6MbaUWapPOgTHULcIBHme1
	 25/goPMFfpAvBSrcqif+aNlR84Z++INsNi5RS+a9Bf76Nvh5pQVI7tk0u/rAQh087/
	 XL9Zdk6JjCanbx5VOAA3IbyGthAr7uY0rMH1M5ZHNCgURPbjn/1d+n0uLfUV1Bn6Lz
	 57ICjnh4U9zRkjVM+b68+PyUbHxtsTrzEuRfzxHIxtIdD+F7L+E9CxHBdSaZP0Rf0H
	 fsP+3WbBzjVYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E375A40E05;
	Thu, 17 Dec 2026 00:30:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5172B2FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 00:30:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3718B40E00
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 00:30:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GYLwzAlFRDH7 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 00:30:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B85540DBD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=k0uIBFiX
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4B85540DBD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 00:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797467410; x=1829003410;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2URDIUb8PlV5yj8VNPJWAyZWfFCBKflCHaensO1B6KY=;
 b=k0uIBFiXUbVHvmIvkF/orKcn3giZRGSRyIijto3bT8F0PPFD55Gryz3u
 pNTEfKjycw+sdAkFQ7a1IZRVulV+t11+H3JbIzkMoxccLZvSlnKByB3/V
 U/iWtVldpnPs8040IC61YDrTzTMx0zOaxbOLHGMN2phsSNPyqTIqohshu
 VfflsB5ZXOvlz2ejAvE/FiII6oxUF1CrENaX7rFiWKC6XUGK+Ex5wKgfS
 NgiEL2638JfV5cHqnJvLKd1I2vOt8uCVcmGWji2gNXsOTa0aI45tO0ZHg
 aX318q55X9HlvqgxKK25Sg2Ag2iinkpsEphgDubM2hrlTZVzZftkmkGqZ g==;
X-CSE-ConnectionGUID: SQel+U30Q4eYk/W/sQfgRA==
X-CSE-MsgGUID: Po85z6MnQ16kdrcexsp0rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6602974"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6602974"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:30:09 -0800
X-CSE-ConnectionGUID: tK5XD7PFROWTylGgOCM9IA==
X-CSE-MsgGUID: iEyT9WeLSfOcESbrbYGvCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19149770"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:30:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:30:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 16:30:07 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.27) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:30:07 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by LV1PR11MB8851.namprd11.prod.outlook.com (2603:10b6:408:2b2::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 00:29:57 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 00:29:56 +0000
Message-ID: <b3291060-7121-4627-b05e-5abfe4f207c3@intel.com>
Date: Wed, 16 Dec 2026 16:29:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] igc: clear tx_buffer_info on setup failure and check
 ring setup errors
To: Yuansheng Yang <0xbeac@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Ruinskiy,
 Dima" <dima.ruinskiy@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261206031215.2280320-1-0xbeac@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261206031215.2280320-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0176.namprd04.prod.outlook.com
 (2603:10b6:303:85::31) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|LV1PR11MB8851:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d8474f6-c8b3-4d12-7209-08df5bd4dff9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|261021123027099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: IrWAwSRp+HuKGBqP88PvYC968gscYywZVJ8xoutref0sGBun/Bx0qaoc6bzQZOEHhG6uhDx+Vd9fS3HOw6VQBFu2481IXv85PE/OqCr/1Tn8Za9kuIcFiXFlrer3NKn8sL55WaC470d+UBsc5v1OSXxTaZUyMi+fIi+JdfHc37tCJkbihjCUSm/6JQBWjQBBuj2Ez2zxBfClVde732xQbdGIN3rFLtOvjgAZeNE2PrdjvtkbvEUjzgPLvaF7KyarjRXqllvN0Y831PdylegZf+ZbjQbYbmpKgfyvWtqvx/49scfCVtUwUA+W7Adp/3XMh06MIxo5bIZOs1Tu+OmPwz2vMXmi4ibGb9t6v5XachvME8Bt23OnS5BT9Uo9dsPPD856eQLWlRfWERsG6KzXQCM+HiG/vx6DKwgNxV63qPVoFmnaYILxpf/dc0l6W/65Fz/hX97Gft0R4K05zpE+qPDwE9XDDJR/AGQEmFLqj6fm9vhc4GCWQ6QarT2IPxio/t3mtU5y5JFyZxtOg0rZf+JW3gNgB+H673tmIbJtG+3K4h2nLTHkQVzLCqd6bLsn2JULwQCLdvUk177vDlbOi8ZqlxUGibfjRrHSSzIzrZwdMzYPFBbuVvJQEOTj0I0vcNvoYXi7fLGJikMOk4DGBG+EnkXGTVqYvHcZdBUgQJk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261021123027099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YU1WRzhzaTZETXZ1UlYrOHNqNHV1ZFpFS21Id1RuRkFwM3ZXL2VNNVltWEp4?=
 =?utf-8?B?OXVhL0xBUUVGZTdqV3NRY1kxTCtPVzhYM2lqLzJSQUFPdGNYZHdyakwrN04z?=
 =?utf-8?B?b1BWVTIzOVVkNnhKNW5YbHZ5Q0t6MGkxUlAvZnNhajB1WVUxNnRuYzNCWkFO?=
 =?utf-8?B?Q0xrT20ydUlrczUxOXZSQlByUHdGWTQ0dnJEVW8vOEYxdUVmazBQa1BXUXBT?=
 =?utf-8?B?M3lqcm5LSFcyNFlXNi9IVUJVVXNncDZtMzRGdDl2QlVFOE1GVEV0MVdqcDRw?=
 =?utf-8?B?OFJlMzRlWHdGbkhURlloa0RPYVh1cnBQY1Y4b3k5OTEyYTFqMW95ZnhmWjVs?=
 =?utf-8?B?TnF1NVJNWEhuRGtRd3JSZEEvQUQ4LytYN1V2RnBzNG1hbjNFOUNpMW1pcUxL?=
 =?utf-8?B?Skk2OVdFcDRHUXUxTDFsRjdtNkcxWVh0c3c4OEVkcTlpUjVkWisvSkM3RXB4?=
 =?utf-8?B?UlNrM2hrY1hEOXU1K2J3RE02TEQ4VlBzSThWY2gydGNNOHYvODVGSGN2T1p5?=
 =?utf-8?B?QldXVzl1SExaNUdqdmxFT2VDdE5UV3h6QUhVNXFOZC90OVN5MUJucXNWcVJa?=
 =?utf-8?B?R0ZUZTVNdThVMG95bE9ualg0eEw5cHNWRjd6ZStSOU5aN1dEczlyWEZTQklT?=
 =?utf-8?B?VHdGRHRFVllIR0l3enVWOU5lVG1oaTZrM3NmTGVSMzZ0NTF0N2VTdnBrL25R?=
 =?utf-8?B?REZCYnNncWQzcjVQSy9Wb2x5NXBhZlZSMEl1ZWtTUk1LdDRHTmxVUHh3RWZU?=
 =?utf-8?B?bWk0NHdsYlkyclhsV1RJUHl5d3ovdklTR0k4ajB6UUhBMXo0UGsrRzF3SThq?=
 =?utf-8?B?WDBOU3RFb2ZqcUVyWTZUbnVMcGZGTlcxR2F5cWY5YSszajFOR3dzRTV3QzA5?=
 =?utf-8?B?TFhaaWE0Rjd4M2x1Q0ErTHNHMWpaZDB2aE9neHUrWU1jV3NHUWpTeDRvanZX?=
 =?utf-8?B?RXk3aEdHRnF5MGkycVlFZm90R3NjdU43WU1kZHpoVkhseko3TituMWdGNExn?=
 =?utf-8?B?Z1FLaTQvLzRWeDNvNkZHaC8rZ0t0dW5TaU10UVUrMXU3bDFqdEtJRi9oOUdW?=
 =?utf-8?B?Y2JlR1JsTGZaZU12SGk5OXFyTGtoai8vMUlteEVtQnlySE8rS21OTkRCOTZX?=
 =?utf-8?B?Ry9xaWtsU0FFbS9NNEd6YjdLTWNYcEUyYUEwQXBsNlY4L1F6QWtYeURnUkJy?=
 =?utf-8?B?akYwQXArZGNPR2VBaEZEcXRDL1RwY21iWk5zRGdERTdvOTRXU05tRUFWVVdX?=
 =?utf-8?B?VFcyV3dOVWJXbVJXYURYSzdTa3JzbDlubHRUMEFhVytWY0Zrdnp5M3Y1MnFr?=
 =?utf-8?B?MlBmdlgvc0R0cGhjOWovUmt4REhYMDltTTdPeUdUemdxdHhZdWlacDZlVTJ5?=
 =?utf-8?B?N1JwZFdDVXo3TXB1TFFsaGpybkYxcDVnbWhHWCs5T2MzL2dGNmNaRFloYThB?=
 =?utf-8?B?WFM5aC9xTU4weHh4MklvMXVjTnQ0Z1h1WHRvaU9uMCtldy9xTUVUUHFLdUps?=
 =?utf-8?B?MUlXM1ZpVE4yTDNlako2NGFjZy9BdytHZmgvVHVKeHczd2s2NWxWN2tVYkhQ?=
 =?utf-8?B?YXhPNWxRVGpFQm1JeHo2b08vZUUvR25FUWVtSThDRzNqbDc0MGRubEhBcTdq?=
 =?utf-8?B?b2pSYUNSTkVXVWVFSkFGcStGVW9JdTR6OFpvMmN4UVJxKzBmQUtVRUFPZkNI?=
 =?utf-8?B?R1BnZTRxdlVXcDNwZXVEUmhpeExVMXVqeGZFTTczOTh4RE5tRDNqNUNxY0ps?=
 =?utf-8?B?N1I3bTk4REFLNG5QTzloeWxlK3BwcnJ4WExpWVMvb2hrdkZlNVVybTB2M2pM?=
 =?utf-8?B?VmcvRktZNGZ0WFBtUmhTWXJLQWwxSHY2anNrUXdNSDAxVjZDazlqSEYwT29a?=
 =?utf-8?B?dEhGWFBHWGJVdlo1SE9QcGlHYkNMZmd0TGN4bXRPUytVTFQyb2lYT0ZMTDYx?=
 =?utf-8?B?MFpKemFDcmlXTHlKUkJqWVVJK3dJRU5XcmhqQlArOXBEa1VIeVdEWEhrYTRD?=
 =?utf-8?B?Vm1ZQjIreUc3aUF5blozYUJ6cHo0WjlEa21uTVd4eWdaMGJVWVF1eTY5ejFr?=
 =?utf-8?B?eGhsUXhpa2tSMXlFQ2lhSjVYZ054NlhMZVpNWGk0eXlxRytHU1lMQWRxQXgw?=
 =?utf-8?B?VFNHYkUvMklEUDF0d2tZN0tUSUwvcTNYVGxyMWJBNS82c3FBT2liUDJ3dEdt?=
 =?utf-8?B?VWtSMldxOEx2dXRsUTcySmlFb2liYXlXcytaYUVCYzBpbjc5enNwMnFCQTAv?=
 =?utf-8?B?RG5KVjNzN2UzenNkSU5LenlFSDZhWUpVOG5mL05ac0x6eldXbE5VaHBZZEFG?=
 =?utf-8?B?RFhBVHdXZkxPWERBdGRJbjV0K3k4MFMzMGRzZEZ3bThSbmQ4QzR6NjJNaEVU?=
 =?utf-8?Q?jZZouviCmQCiWl2k=3D?=
X-Exchange-RoutingPolicyChecked: YwUC1+leJjy5Nfo7YJUhb5G+gYC75fw+YO1vJ+sJTRpbD27LqogVIZdrGgDwYpsqmfAdbdAYHMMn+eSXzKfMz1APAxhUMiw+dGP0NmsAa+gnerxf0pZhv7/PMkEeIYZdO0eKVBmRNHGIgSENW4WZEuT0JY6sHzDlckGnDT7mQx7hoDEwwNjbjdT7I4Jid7ZRIN4FqALyiAauf/x/x4NQCw2xPAr9zf2KytPVBYthPhmruHZ25Hn6a3BJ5KE+7Ok2krU/uBtEG+Yzr3ESHdvDoT9uuoCkN+aIQHxb8x7ztWzmpewzsACQ4bsuqw6mpSLsMtKDqh3YvKR9mD4+7mN5zQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d8474f6-c8b3-4d12-7209-08df5bd4dff9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:29:56.3158 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6NbrsO31Kaf9LDQNypPbR7qC5rkX/IOvWKKn4DsKM7iRA+cOMBrLBomugdMIZJM1mGuHz5/mSKAfv/tNYEail/jiobSDtkuwdUswVV6sT2U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8851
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 7:12 PM, Yuansheng Yang wrote:
> In igc_setup_tx_resources(), if dma_alloc_coherent() fails after
> vzalloc() has allocated tx_ring->tx_buffer_info, the err path calls
> vfree(tx_ring->tx_buffer_info) without setting tx_ring->tx_buffer_info
> to NULL, unlike the symmetric error unwind in igc_setup_rx_resources().
> 
> Additionally, igc_request_irq() ignores the return values of
> igc_setup_all_tx_resources() and igc_setup_all_rx_resources() when falling
> back from MSI-X to MSI interrupts. If ring allocation fails partway
> through, igc_request_irq() proceeds without aborting and returns success
> or unwinds into __igc_open()'s err_req_irq label (or a later
> igc_close()), which invokes igc_free_all_tx_resources() and
> igc_free_all_rx_resources():
> 
> 1. Calling igc_free_tx_resources() on the failed Tx ring enters
>     igc_disable_tx_ring() -> igc_clean_tx_ring(), triggering a vmalloc
>     use-after-free in memset(tx_ring->tx_buffer_info, ...), a
>     NULL-pointer dereference in memset(tx_ring->desc, ...), and a double
>     vfree():
> 
>       BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
>       Write of size 32768 at addr ...
>       Call Trace:
>        __asan_memset
>        igc_clean_tx_ring
>        igc_free_tx_resources
> 
> 2. Calling igc_free_rx_resources() on an Rx ring whose setup already
>     failed (or was rolled back by igc_setup_all_rx_resources()) invokes
>     xdp_rxq_info_unreg() again on a ring already in
>     REG_STATE_UNREGISTERED, triggering WARN() in
>     xdp_rxq_info_unreg_mem_model().
> 
> Clear tx_ring->tx_buffer_info to NULL after vfree() on the error path of
> igc_setup_tx_resources(), make igc_free_tx_resources() and
> igc_free_rx_resources() safe for re-entry when buffer_info and desc are
> both NULL (checking xdp_rxq_info_is_reg() before unregistering XDP
> state), and check the return values of igc_setup_all_tx_resources() and
> igc_setup_all_rx_resources() in igc_request_irq().
> 
> Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Compiled drivers/net/ethernet/intel/igc/igc_main.o with W=1 on x86_64
> (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
> QEMU guest via failing dma_alloc_coherent() in both
> igc_setup_tx_resources() and igc_setup_rx_resources() followed by
> igc_free_tx_resources() and igc_free_rx_resources(): before this fix,
> KASAN reports a vmalloc out-of-bounds write and null-ptr-deref in
> igc_clean_tx_ring() followed by a vfree() warning; after this fix,
> 10/10 iterations unwind cleanly on both Tx and Rx paths with
> tx_buffer_info == NULL, rx_buffer_info == NULL, and 0 KASAN, BUG, or
> WARNING diagnostics.
> 
>   drivers/net/ethernet/intel/igc/igc_main.c | 23 ++++++++++++++++++-----
>   1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index 1fb5f3cbe..8dd5a7196 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -281,6 +281,9 @@ static void igc_clean_tx_ring(struct igc_ring *tx_ring)
>    */
>   void igc_free_tx_resources(struct igc_ring *tx_ring)
>   {
> +	if (!tx_ring->tx_buffer_info && !tx_ring->desc)
> +		return;
> +
>   	igc_disable_tx_ring(tx_ring);
>   
>   	vfree(tx_ring->tx_buffer_info);
> @@ -384,6 +387,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
>   
>   err:
>   	vfree(tx_ring->tx_buffer_info);
> +	tx_ring->tx_buffer_info = NULL;
>   	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
>   	return -ENOMEM;
>   }
> @@ -501,9 +505,14 @@ static void igc_clean_all_rx_rings(struct igc_adapter *adapter)
>    */
>   void igc_free_rx_resources(struct igc_ring *rx_ring)
>   {
> -	igc_clean_rx_ring(rx_ring);
> +	if (rx_ring->rx_buffer_info || rx_ring->desc)
> +		igc_clean_rx_ring(rx_ring);
>   
> -	xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
> +	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
> +		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
> +
> +	if (!rx_ring->rx_buffer_info && !rx_ring->desc)
> +		return;
>   
>   	vfree(rx_ring->rx_buffer_info);
>   	rx_ring->rx_buffer_info = NULL;
> @@ -6150,8 +6159,12 @@ static int igc_request_irq(struct igc_adapter *adapter)
>   		err = igc_init_interrupt_scheme(adapter, false);
>   		if (err)
>   			goto request_done;
> -		igc_setup_all_tx_resources(adapter);
> -		igc_setup_all_rx_resources(adapter);
> +		err = igc_setup_all_tx_resources(adapter);
> +		if (err)
> +			goto request_done;
> +		err = igc_setup_all_rx_resources(adapter);
> +		if (err)
> +			goto request_done;

I think moving the MSI fallback into __igc_open() would make this 
cleaner. That would keep ring allocation and cleanup in the same 
function and make ownership clearer, rather than having 
igc_request_irq() free and reallocate resources owned by the caller. 
Allocation failures could then follow the appropriate unwind paths and 
avoid the need for additional NULL checks in the free functions.

Thanks,
Tony

>   		igc_configure(adapter);
>   	}
>   

