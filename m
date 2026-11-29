Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE0C606A31C
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 12:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YkPMORZy;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cO/GUZny
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCE1840581;
	Sun, 29 Nov 2026 12:41:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cakFVwSEsrR8; Sun, 29 Nov 2026 12:41:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 439B240582
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795956119;
	b=IE4hWceVU3C4iXxxJC4YEV8Ik9ZFkbu6utX1xr+rXoPWe3xXFiqb3PtBpbUVL+LJ6nVh
	 C+w+ifG3PIVzV9DQz7rJdcg7OnQdhOry4wdC2EUvwXpNm+hMywsrjCzLw9vhmyGeEsGi2
	 uK8OvBJ674TkZJzGKgiOvfMhXdZUagkEAKXo8JHJyHZh3xKd7yVS3gcFleu79n8nsfrUi
	 /epGvCH2UDNmZzvWArOyTjHyf2CrSyE7PG1Bdb/MD2birmQ2Mw1oHz6hAsHAXHeSZhgQw
	 krpYs0tE4DOBlzsXojiUbZBW4jfLGWwS5RvmI5SPEhew+4a9sCN4rOFO0aqnG8OCcJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795956119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:Content-Language:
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
	bh=QkmB7kCRXtnE3NuDHfhfg42ewGXIGNdnc+RXadRxubg=;
	b=PmcCDxStM51eKJQqrtSoXi7H/PwKO8u4V9+T8knJ2SMaedBiI+8l+ZIDDEQRnFJfDmGw
	 gfvHac68fdI8CPU5639DXWFkP7EB64Lfd5y6xkiubAInKx7AfIGtD59SNoRF5cKGhbkq/
	 7nhyAT9GY9bE0ZdGrFZA3DE42wvgafDgPJKh0pAqmVqqSI4rxWN6vk8ChfhJJbTcirbyt
	 eafzl0sWpZ+chaef7+vDV2gkJhdepw+tAnoaNm9hE96u/HzQp4E5rjno45L208L44RV93
	 v2ANWAiKEbU0R5KAiBa13guldHCqTJoofqPzJygkYbhM8Aa/fSnkE6GMcWIM1RMA6fQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795956119;
	bh=QkmB7kCRXtnE3NuDHfhfg42ewGXIGNdnc+RXadRxubg=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YkPMORZyJYkYvr663PnwB1JoXFreht/OJD02Z21Xko+Xy6yzsk+SRpTvkssbRgY6U
	 ll57PQuet5XfHib50DNhuEtOyUOqcswmQq+MmTSPrzyRhJ23PWxEy3Jbup9umDAG0U
	 Jvioww4iKWikrBh04CmEjGg7f4M8iztLie7ii1RvvpbOEQEx4d9hicT+b+dtGyIhCa
	 UFY2NKB4IQoanC0ineqrMET2wGXboCNLrbrk5x+sPPDVc+Ahpw1hpAnDDkIWt/lAdt
	 n6SctQ5aYsKOeiCD4fre3jA3kFy+QV5gci6h/6mvYsHGkTDqk3WxxdOjQLgtPZ3M5O
	 wwFVzI1j1/EVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 439B240582;
	Sun, 29 Nov 2026 12:41:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 747CC2BD
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:41:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 657DE80C04
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlMBLGngUSD7 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 12:41:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75DF0809B0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=cO/GUZny
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 75DF0809B0
 for <intel-wired-lan@osuosl.org>; Sun, 29 Nov 2026 12:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795956118; x=1827492118;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=oECGSGrKrA/Av5WGM0K/X7a9fYmKlQGU4yEoJu8xoqQ=;
 b=cO/GUZny+Iv+wMOYBnW5C8YW5hWXtLhHvszHXI7jOXfZ8UrVHga+bVvV
 1P+9Cbc/aBSjiPtD4GFIqIxqA53WpJGaapu5RJoMCSFs7oaFwNnTxRPn4
 wmwztJ8LwUsJ4GYrhhR8DE1/+RSNKHy+r+5ystG3TN0d/zMhZoLZZ10eG
 rrv58CCwE6PdUtFzSZhiIsKlDr0VL5K6vafQqEppgs8WrTt5VQOhV6di1
 fUNYD3w4Wvdf3eYlfnmVeAwBirEsm8eFIKA4/gSLZHKuViTwBWdCsb1i2
 LKTZfHpWsV77qR9mqKTkuyptpG5DxF1w/GjlsyMLUE8RgXKWMJeSRhk5Z A==;
X-CSE-ConnectionGUID: xgUK1Se7TTi9iJF1CKZEsg==
X-CSE-MsgGUID: 72vlhHr7SXa2cqB04v1jJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4683871"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4683871"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 04:41:57 -0800
X-CSE-ConnectionGUID: fJbzTudnTZq3WmpLHE8arw==
X-CSE-MsgGUID: 5AqiVP0rRK6tyFVwHAr6EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="13259871"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 04:41:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:41:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 04:41:55 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:41:55 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by DM3PR11MB8757.namprd11.prod.outlook.com (2603:10b6:8:1af::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:41:51 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 12:41:51 +0000
Message-ID: <e06db4a7-7c79-44d9-b32a-247baaf8980f@intel.com>
Date: Sun, 29 Nov 2026 14:41:46 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [iwl-net, v1] igc: Fix typo in IGC_NO_QUEUE macro definition
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Sasha Neftin
 <sashaneftin@gmail.com>, "intel-wired-lan@osuosl.org"
 <intel-wired-lan@osuosl.org>
References: <20260922103434.55912-1-sashaneftin@gmail.com>
 <IA3PR11MB8986C7D5F958DE30DDAA3455E5832@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <IA3PR11MB8986C7D5F958DE30DDAA3455E5832@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::6)
 To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|DM3PR11MB8757:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c583f0b-713d-44d7-2381-08df4e1623c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 9G8qZQGS9SU/ntqhOZy70O4wT7Twgk7rqmhF0DRGKvMHGb/0Yrl/KrYTGN1zEXxsO3LcQ2Gs9n/zKSmsfP8oLznmeanwaHRQr9MKw8H3NsKEMryvQpUp/3wjfa++xlaVnEL8sNtnoENC9L590PT5t7z3iLz6CiEi3MQ0TIPdT8a09Es889fCAJSu8zFfey/h21g60mjymOfyLC/XeJ2nNQQkPPWhBHATd99DIy0oOI/OVT2/++6k1wH5D6cCqoe2FLMtfNfX4y8LRBm+wKNQXod9yHmeR2LBLbGrx5irhEzRHO/vEEk7FT+xaw+TPMHn7CpqxO3dk/mnk9S/mGLxznoKDLam8PulX465vltObDZfUMXiEeTBOlSxA/7vcofnl0U/HvqBaMczPfoF67mCcGrm/y4w5E/qQPeR1+axRc+MMvdhSoV4aBa0Du8yK1jhNWmyIE5hBqcJCYEWr1GnoJ2OevrGYcHLZDaClINwTBNitdoDiUS7EPFmVevSi7vV80mYPXlF+xfx3F9hkTy0Em1rGKSq5suTO7xfsHCfQeT2sBwAjneNrcIyHKfREOgZpXjGBZ7BEz0ZgPDK0roDLBgGmYrUz25I+63GvE3S2sP5+oUK8vxB4OIV8xJXUjCjQEaEeY3HwfXQJMw7qwaPcJOLUUW3Zc1S+7YWJH5KeB4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aUJrTlllaVdyMktWbml5clNNeTBDN3ZRUDZleFUvQXZFWEtTQ3dsaHl5SUJl?=
 =?utf-8?B?NzBlUksraTRUc3ZDZGJkdy94LzlsYlJTM0x5OGlGalBzaGtTa0YwYjR1OEZS?=
 =?utf-8?B?RlNWYW41KzNOeS9GdHpmbVh3QklvaWtvekZQVjUxM3pOL2R6c0pwVm1UTXBl?=
 =?utf-8?B?OWZ5WklFVU5PejBvRlQ3ZHQ1dTRYSlpvVDB5SStxdkJlNjVoek1JS3QwRStz?=
 =?utf-8?B?WTJRNG9acUN1N2ZPZmR6UG91SGUwU2dMelF3YU1kSmZPTVN2TTl6Y2ZleDRp?=
 =?utf-8?B?MEVNVlphejRjMlJNRTk4UjQxN3VEOVcvSFJOeVI1Njlqa3o0elpXWHpPM1NB?=
 =?utf-8?B?dG5UQi9SQURoRExOZ05CU2tianp2N2NGQnhZM1pmdGVHeXB4RWhsVVVKU25U?=
 =?utf-8?B?N2MvWE9UR2Y5UExvdzdMR1lUSzlYR0xvc1F0dTFTS3JuTVBFbzZJMWFpRzNM?=
 =?utf-8?B?ZTJwZWJlSHpJM1BpUEpsSDFIOGZvdDRmWU1CcWZMOHFQRnpWdVNlVEhaRUhW?=
 =?utf-8?B?Z2tzYjAyUG8za3NVS3dmUHcxc2hxOHI4bWoyaVZzanN5Y3RhdjFEWE9Ec056?=
 =?utf-8?B?WnlPRUhvd0hyTWNON0w2S2JGc0R1SEhvdTNhaFFWSjB6OURXbGkzRHluOHFY?=
 =?utf-8?B?NXhFMkZiNlJVSnh1SlhGT0ZVS0FGYzJNL3JMSnZtU3U2a3AxV1BFWXNqd1pU?=
 =?utf-8?B?ODRLMzJUTHloZWo4UkNaLzFJbGUzRDF3YjRZUGcyaXlodEhZajdHbHZwUWRW?=
 =?utf-8?B?YXFBdy9Ec0ZKRzBHbzdhZG9WMDdvMlBsbCtDR3dlaXBvOWNTVUExVEYxWDc2?=
 =?utf-8?B?bDVBZUZYeU5BMkdSYUVoRnBZT1BpQkR0RjRpZGFJNVExQzdoeEx0Q0l4UkNn?=
 =?utf-8?B?YWR2Y2F5Ym5KcysraTAzT0tpSHFobHFheHRnaGZpT2t5WXQ5dkQ2ZEQrMGI2?=
 =?utf-8?B?STEyc3ZuVEVHZEl6TVZSWDhLT3EwcXlXM05zK1FJN0g2SmlyVm9pc0lTK2FE?=
 =?utf-8?B?aTJwK29laUZqM2VjUkRSZ2UxRzRmMVdmbk02MXhPalRTTjdmdVMxc0g1aTZ4?=
 =?utf-8?B?MEdDYllxeHErdUFvRXNGRVJ1cEZKc29peTArQTJ5ZFYzYXBkL0tBendSVHh0?=
 =?utf-8?B?Wk1aSFNpK2V4ejUxYTFRTGhsYWR3dkJhcXFsRXhIQjQvS0hZRUtOcERmU1Av?=
 =?utf-8?B?OTR6Q3pzWEZMTFhWSWw0elA5VkgvSlZyV3NWUWVnMUQzRWNqdzNacHBJbGI1?=
 =?utf-8?B?YmRVK1BuTE9HN3d1Z2wvSmlUYWJjSmlXanNZVWVESm41Q1RQaXNPWnJMUTMv?=
 =?utf-8?B?WjJiRmY3M1YwTDF6OVR2R0JwdFNtU2Z2QTQwYTZrZi84NzJ5eTg4NVpSd3M3?=
 =?utf-8?B?bk51N1M4SSt5cjZNZ1J5T2Y3UTJvVG91REtKOCtadlBJamxVaVNBaXFydE5a?=
 =?utf-8?B?TFhTTlRZVWZyQ1pTdlpnaXFwVjliN0FCNkRWMmJqSXM4Sm4xR3piQmJDTVZs?=
 =?utf-8?B?UmZyRlFTbDI5TkZGalgyODBORjlYS2d3STFLWkk1SGNFendmdUNDOEdUTXd0?=
 =?utf-8?B?aFhvL0tWbTV0cTcyL1hrVCtYS1ZVYVZxclBhbjBncy9ueTJqeGtxWnc4K05i?=
 =?utf-8?B?SjBqKzFXVm1DYXdhVmRVcm1rUlMwNFRPNjc4OG5JWGcyeGpNNjFCaUx2S3Rv?=
 =?utf-8?B?N3k5MjFDamJaY3NsODE5WjBCTTBuTmNlNW5YYXJSMGoxcHYvb013WW04TTNK?=
 =?utf-8?B?dE92OWVwckV0VWxYZmM5SW4yMmZYelFQZHZtdHl1MkN1UnAzR1hNTTRyT2h6?=
 =?utf-8?B?UW1yMXd4TS81TWdFQTRhRjgwZzVwdHRabkVWNWt0TEJqVXFYSmNNTkNRMzNO?=
 =?utf-8?B?NzYxdDBtbm41d0VETlp1STJ6WWY0UTk5R3Jpc3JuMjdaNkszTC9IeXo3NWFC?=
 =?utf-8?B?UUU3SzdJN1BocW9YT2xQNSsyRVBWaUtpVmwxV0t0WHBzSThnWUk4V3dWUXph?=
 =?utf-8?B?WC9lWnB5VnNORnMyV1U2ajgyanFJY05kanF3NVF2QVRtUWhiSU02OS9keXRu?=
 =?utf-8?B?U3pMTXlJRzVyWHFoR1M1cEQ0UjlWeGxsV0tDNTlGZWNHS1pkbitkR0c0K09w?=
 =?utf-8?B?N0NNU2FzLzZ1SmV6ZTdFNDVqS0xlVFpsN3ZZTXh2L2tSVzRjNTlBVlJHbUVD?=
 =?utf-8?B?VjBsQlA2bDd4bXhTL1NQL05jVUJ1bkU0YTgxQWdNa01XNzRWVkE5dUk3RzJa?=
 =?utf-8?B?VGZqRlcvOXlOSWplU2x4dkFPaitjWDdrRHFlQjlhb1RGdEF3OGpHcUxUbUN1?=
 =?utf-8?B?ZllUbGJuSG5sYkswdWpBbWREYnFMNmFTS0t2VmVidzJQZU1FeTljUT09?=
X-Exchange-RoutingPolicyChecked: nu4RqShirRJOgMDkAIcowVnzS+wSOQaO2PxHbxv3gWaYssuM2J+trR79Y3Y/PrtytbPUl1r9X4XXgFmI55SNh12qQ9+OKH1Ro91S1yBIDe5i9av4mpWyKW9/55AFrobn78k6VSeCN0RRsFYK4lvzneYb0m6g5bM/2VWtbn6zudXhRrP/9f5ihg9a/L/A+fs2qHshtHAU/pM40H5FovhEwOL8Tf45gvBqmYf1oQyZUO9WXjIaQe4ofXMGahx/9Zj8ED0sm4AMIV6kOaPOKJHnCfGpE3sH2CTDTcZr9feOFpgjQFeUiIgAnGofq2WlXcs/e0LssaLZQyl7pdyZRHeEUw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c583f0b-713d-44d7-2381-08df4e1623c6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:41:50.9723 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9gnYQZHVLL1JMnQcGx6Tsb7WX/IE69NHCsH7WUGTKu4t6BBeKKCpyoqNCd01JYIt/+iTIGU7UNI8jhRp8qQKDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8757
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22/09/2026 14:13, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Sasha Neftin <sashaneftin@gmail.com>
>> Sent: Tuesday, September 22, 2026 12:35 PM
>> To: intel-wired-lan@osuosl.org
>> Subject: [iwl-net, v1] igc: Fix typo in IGC_NO_QUEUE macro definition
>>
>> Correct the macro name from IGC_N0_QUEUE (using digit '0') to
>> IGC_NO_QUEUE (using letter 'O') in igc_defines.h and update its usage
>> in igc_main.c.
>>
>> Fixes: 16ecd8d9af26 ("igc: Remove the obsolete workaround")
>> Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc_defines.h | 2 +-
>>   drivers/net/ethernet/intel/igc/igc_main.c    | 8 ++++----
>>   2 files changed, 5 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_defines.h
>> b/drivers/net/ethernet/intel/igc/igc_defines.h
>> index 3f504751c2d9..ab55b88d4d96 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_defines.h
>> +++ b/drivers/net/ethernet/intel/igc/igc_defines.h
>> @@ -721,7 +721,7 @@
>>   #define IGC_LP_EEE_1000BT_MASK	BIT(2)
>>   #define IGC_LP_EEE_100BT_MASK	BIT(1)
>>
>> -#define IGC_N0_QUEUE		-1
>> +#define IGC_NO_QUEUE		-1
>>
>>   #define IGC_MAX_MAC_HDR_LEN	127
>>   #define IGC_MAX_NETWORK_HDR_LEN	511
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c
>> b/drivers/net/ethernet/intel/igc/igc_main.c
>> index 1fb5f3cbe93c..ba75350291f5 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -4223,8 +4223,8 @@ static void igc_assign_vector(struct
>> igc_q_vector *q_vector, int msix_vector)  {
>>   	struct igc_adapter *adapter = q_vector->adapter;
>>   	struct igc_hw *hw = &adapter->hw;
>> -	int rx_queue = IGC_N0_QUEUE;
>> -	int tx_queue = IGC_N0_QUEUE;
>> +	int rx_queue = IGC_NO_QUEUE;
>> +	int tx_queue = IGC_NO_QUEUE;
>>
>>   	if (q_vector->rx.ring)
>>   		rx_queue = q_vector->rx.ring->reg_idx; @@ -4233,11
>> +4233,11 @@ static void igc_assign_vector(struct igc_q_vector
>> *q_vector, int msix_vector)
>>
>>   	switch (hw->mac.type) {
>>   	case igc_i225:
>> -		if (rx_queue > IGC_N0_QUEUE)
>> +		if (rx_queue > IGC_NO_QUEUE)
>>   			igc_write_ivar(hw, msix_vector,
>>   				       rx_queue >> 1,
>>   				       (rx_queue & 0x1) << 4);
>> -		if (tx_queue > IGC_N0_QUEUE)
>> +		if (tx_queue > IGC_NO_QUEUE)
>>   			igc_write_ivar(hw, msix_vector,
>>   				       tx_queue >> 1,
>>   				       ((tx_queue & 0x1) << 4) + 8);
>> --
>> 2.43.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

Tested-by: Michal Cohen <michalx.cohen@intel.com>
