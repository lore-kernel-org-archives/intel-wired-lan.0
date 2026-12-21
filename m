Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909B2606A33B
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fJl+UDV9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E6slTXeP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 67DC6605EF;
	Mon, 21 Dec 2026 14:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id udhMIbgE0DU1; Mon, 21 Dec 2026 14:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7114A60609
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861616;
	b=g/z4PkVijjHgBflU/3xO6lptcxjl9nUebdYqJ4BMZ0opmamZEdMmbCALnBKUqgBk3aYa
	 oJbGUqNbcupKHbw0F2nesLQ7ExD4+wWS8efTtrquEPicHbPR/E3H5VYSd7nG8N7fWEPpO
	 ymxW1ILqbwjzF8g4rpvJQx3xTv3gN9yPpTreWvJpTPwsxgzB4MOafeijYCK3DtSGyjV0M
	 KApCtCwMkvIiv9bRWvh9HkTbBL9ATLcb9S0OQBatHp2qDslsZxLIA6EihYx5rDvzRCI3n
	 dobeJdi/lmKOlgcmTD5OQ1gH2TFxb7n8LxDa2+HeC1axyY4jnhJ22rvP8GQ903QK7Dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:From:
	 Content-Language:CC:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=ZcMF5ontwgZqDEk1gKqUuNtnXnpCloFCir8qykauQCg=;
	b=A7Rl05axAbnoyNf4PfZO3ARuEvu+jVSVCkKyySc62PWDUeP+YGk0klVQeRhhGwdP0bWM
	 2Wfl28nOqeSS78ItqJxYxOokEL7jdBOKWoo+pXP/mQDgfwnAKHZWGPLiD3PIGGVJcLEKg
	 Chue8hrxAIGsJ2YwIgSiH7oDV3iI0cm4lHPjvr+HCj+J9qu7de8jZCsXMxTfU/CV8SfZE
	 xjSNvK6BqFa5ZQkxosLqlD3ECu7YF9pfTM9aM7jso7TkodAn7wqF9hSM72j1syEK0RVZD
	 7+fkEZ85yaWUVI7ZbnR6CFYHn+3gentcFyRdj3MMVPHX6ob57rXODQ+pSs9gHCBJOsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861616;
	bh=ZcMF5ontwgZqDEk1gKqUuNtnXnpCloFCir8qykauQCg=;
	h=Date:Subject:To:References:From:CC:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fJl+UDV97gjBfVuJ84+4vBov720J7s0e0MPiK+m6L5QQnHuIdCvoeHI/kA/Ux15Gk
	 JeZiV2lUBO8L5j1TI7vLt06O8sBzc0Zn+RHvLN6h/o86OYcR0RwxeMUzeboXcn9v02
	 gaVHcg0DisrZi+Dn0NPQEhrJab5ZeD6PQ2hV6Qz7SgR7VPpR7k/AvosoXzsPBAPygH
	 f3zVXY48JGNJQ1iasKTDLwIln6l4OKifS1+SQnQgNJ+p1OG2zuq/1ThPc2S4yM0ZMo
	 UBFVYCliy6YQj93dh7m717IaWAAxDdJ4UhYVraKeWHiezhQsBruEldpuoZIWbVfluM
	 DtmnWpBuY1BBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7114A60609;
	Mon, 21 Dec 2026 14:00:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D10EB105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C250340120
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HKBO5jZRjzKZ for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2C03C40103
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=E6slTXeP
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2C03C40103
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797861613; x=1829397613;
 h=message-id:date:subject:to:references:from:cc:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZcMF5ontwgZqDEk1gKqUuNtnXnpCloFCir8qykauQCg=;
 b=E6slTXePs0L4Eg47OOWn6iI9ERS9qMAkQcNCWcFyCQJ6vAy9Pk7FMxS/
 qg1zFx7dqyGHwIbRqO59OhOSQr3nbYT57hlSzH5uWyT3wtwKiE4Exm6iD
 VgkDl+ZVX0v3AwAnGCYEPUvlTJNY8EOOzpgAwUBv7+dJj+sttsWgq6var
 r5LTyr027w1QV03IgTn/rehbLonTyXCUrrHVLAwpxlvf4tKB0o9Rv0Rpk
 bRoYcncyMIWXdbBoAiEkv0hzvinEju1hrXb68+0ndsUAxHdncD3k/XGgD
 p2OwyV1vCipSUeeqO4Wdnf25DaOHvpyQj/K5W1iAiMuZzG8DR7me/SC/c A==;
X-CSE-ConnectionGUID: Yz3DV1U7QHisuh/agFaXww==
X-CSE-MsgGUID: aWI8p3tORq60iJCfgIOj2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6864464"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6864464"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:00:12 -0800
X-CSE-ConnectionGUID: mn3kWrvDQpmIscU8gvBDvg==
X-CSE-MsgGUID: 5dHN2CQ3TmOqL2hwOfEuMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19471358"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:00:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:00:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:00:11 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:00:11 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by CH0PR11MB5266.namprd11.prod.outlook.com (2603:10b6:610:e1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 14:00:09 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 14:00:08 +0000
Message-ID: <7d4fe4ae-43e0-46bc-b17d-12be2cadfdf3@intel.com>
Date: Mon, 21 Dec 2026 14:58:32 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
To: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-6-konstantin.ilichev@intel.com>
 <sashiko-outbox-278858@kernel.org>
 <SA1PR11MB66136DA5CA56144130AFF0A4845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <SA1PR11MB66136DA5CA56144130AFF0A4845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0023.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::12) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|CH0PR11MB5266:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c998c23-bfe9-43fd-afc0-08df5f6ab88d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261022113327099003|261026140227099003|261028144727099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 3G/HEjkabqLpDfckL3efFRJSLyBBpiW4IKlp2p0GDWpeU8lAThlAm052pNP3huSSx2IWPnCS0VtAXs2Y9iwRSeLLM7y6KXgw2nu/Xx2/VH+aU+dP/AuD79JYv6AFsZwfxmrPKpv1NAXItkTMVWLmMsgG+0ThQ5kFF0DskmBsOEWgViR4HP/Bx0/NxqvY2m0RnPrSqAk+wuJpnP/eCDIZqQiCcdGs/oEvuLdCII2RJfpzCjgQKoG5XXY2WxHVrZXMdaPq2LHKYkNlltZhmNeoG5oIXqZuLyK2dE4JOhbO87/e/pVnVoEDYUXpMTmzxHp7M4QHSkKMcUQG4khXoZETeF95KJVeREfzjXqZBnddxbJM79CzXM6v7kf/DO4Zev0fpE5yDS+81PYxuwuFo4pi92vyXxwP8MbqXt78NloKLF2bqrQUdwi8Ly2rgX7scvhBgDeshIFy8f21VCPvvQ3AoTUN2+bB2NOYk3yxW0WgMUQEMhF75WEFYm6JyIFKZySFvxzn8/vlTufJU+Ru6u75Dhw9oYEkqShdSa3A5PoOlY9BQacue+PHIIsV4a6B5EXC9PrV2sE/SaYK59yWQLfb+yCuTMP4KZ73g3AvuUe/0cEo5QnY7SUIMc9ek7qRfAipB7X7tpGChyWsXnrcw+nvmZCwNXU852+92KRp2lFALug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SkVLejA2d2dwMjM4ZzJNSWhwZXJ1QTduMDlkK0E0MUdvUS9VajRHVUV3MDYv?=
 =?utf-8?B?OWdraVB0aVdQZjdPalh6bG8xNVY4U3NDbUpCWEdJcDd0cUhnK21ST2ZBanZu?=
 =?utf-8?B?b1FIQm41Z1pQYkdHWENBQ3dCK0tGeXdqK3NYTDhnTjhVUjFnMlE0Z1NOdE80?=
 =?utf-8?B?V3c4dnJ6RGFYaTllRy94a3g1MjhGVG9ZSGdZRUhENzlkVnNuVnFGLzRpdkV5?=
 =?utf-8?B?KzlSQ01RamVZUlI3TmVtYStjQkp0T2RhYnlFMnluTFFkbDlJRURxNkJBa1Q5?=
 =?utf-8?B?MHVQbG1OWHFaMVR5OTNiZ0dKU1ZPTmIrcGNTeXZUY2U2a2NqMWNZakM3anV5?=
 =?utf-8?B?ZkJPK0NndVMvdmZFUkRNdmFxNHRxdFcxVmU2Z2x6U041b2pkUk5jV1ZnVTlJ?=
 =?utf-8?B?WUcwRDROWC9xczZMcWdFVmNCQ0hGTVV5MmNyRnhwUGJvWHp0am1UYVltLzdE?=
 =?utf-8?B?Mk5mL0VJN2J5U3FEUzNPN2U3QlNtU1B2azlBQmJEdWxGcGhtS3EwSzR3SHlC?=
 =?utf-8?B?MmhJWHN5enZjRmlBRXh3R3d3QTl2WENHWTlnYlFnb2ZRb04ySmVZVlAycjFI?=
 =?utf-8?B?V0NHK0YrbUZaSk1GY0dVQTdlQzZFbGR5eWVPSU81T2tYQ21yenRVTVo2U29L?=
 =?utf-8?B?UmN4ck43TGk4N3p0RGE0N3hySFp4aTU5L3ZMZkpjdGpGSXcxRndaaFZoVVky?=
 =?utf-8?B?aXpYa0wrZm84UjNGM0FCSkd0Q1BJUXI1QTVYUThEMExqTkdkZjg0M2MwVWVm?=
 =?utf-8?B?OTFrZjhhN2k0RzRHd1k4bW1sRFNxZFBPMG0xQmY3R1BjWVZyVGZMNTdCR29h?=
 =?utf-8?B?SzI1bVo3TUxzbXdXSGZQWDZXbzZGSHZaSFFsL1hwdEYzOTNKZ3FmRXlOajBl?=
 =?utf-8?B?ZXBEcUxXWkU0cHdPeEsvczFuUGZRcytiQ1gyUDRTeUIzdlpoY1YxVXV6aUVG?=
 =?utf-8?B?TGhJclFEWWd0b1NwUll4WFFtQUY1VXVJbStKOU5FUnJiM2dIRGFjMVlQTFIw?=
 =?utf-8?B?Yjh3dUNZSjYxMU5PWGNlR0RCZmtOaFVkbnRvWVdwYit5ZkxQa0c4QjdMZ0ov?=
 =?utf-8?B?LzFPcXhMRTl0TDQvUDFtWUlEb3phQ2dzNXZqTFJhdlJrNnhQem5iLzJPNUNx?=
 =?utf-8?B?dzdpRTZlZW9STk5ERmlmMDhBN0s2dkpFL2E3ck9KbERIWW1wajV0eWdUb3E2?=
 =?utf-8?B?RFcvdzhMUE1aUnVRdUJvUVJLaU1tdk00eE1uNjdzR2JCSWZLUGFjaS90ZzhX?=
 =?utf-8?B?MlRIeUw5VUZvRitrNHFjZU1OQmdhYWlvRk1EbzVJbnRXSWhSS2xHZkVRNmp2?=
 =?utf-8?B?Zjk5US9laTFpcUNyenFIWVJwN2pJZ1Y4M2g5cmczVnRaaXZSV3RFTWxSUGhx?=
 =?utf-8?B?aTduRk1jbThwRDFWQ3pZdWNNTExaK2RRZTVJWUVlRUVxQnRSN2JWdlZhQmp2?=
 =?utf-8?B?d3lsUmxrcE9YQjZsazlkdmZJbjNpZDVKRnBBK1ZZOXhzN3VaQXVmT1RKU205?=
 =?utf-8?B?eU0vVEhSRTgvbERTZWJ3S0phWEswTmdrSGRmRTMyaHFqTUxHcmdsU0NXOFdS?=
 =?utf-8?B?MzlvQUo0eGprQVVScERXWS9zN2lydW5hcXF5dTk1cm9BVDd5aWVpb2kvSWhv?=
 =?utf-8?B?UFgzME9XU3dUSEVYTVl1VENWWWdXdEZTRVF6aHIzcWM5SWxWSnBlR1Vib2pV?=
 =?utf-8?B?bTk1L1dkZFBscmhUVC9EU3ZLOWhOWk1YYWxrM0xScStyakhjbGVYZzJDcHh3?=
 =?utf-8?B?cDhyMWcwMGVqcjNwVzBtVnpyQmpoWm1kYVNZT0FUcHZnVHF0NWY2NFNNbzhV?=
 =?utf-8?B?SHA0UVRJaEExajZZZXk1OU9DUHdEUE9SdUM3UjdGVkJ4WnR5L1RLcmRMUDdR?=
 =?utf-8?B?TFZJMytOVGNNKzBLYTN3cUtjcG9WczNxRGtwc0xGNVA2bnAzWGVrRFdZSi9V?=
 =?utf-8?B?YW5CMXROYm1Mdzdic0VQRGtMS1J5RGVuUWRGYjhhd2FYY0hPM25oaHU1YnRX?=
 =?utf-8?B?eGR4NGlBSS82ZzZQcnJuWnMyTTV6T281em04cU9uNk41VXpxUkoxR2Vmb1J0?=
 =?utf-8?B?YjljTndDOU0xdEN5VUM2dzlUZUFNV1JWRU9BRWsyYW02SjRsZnZXUEdFNDBS?=
 =?utf-8?B?c3BYU3ExUHYvUUhYRFVHTHFKVVE1RmZrK2Z6a3JEVURPZlRWSk0zQnFDYlpa?=
 =?utf-8?B?QnkyMkQwMVFVWVVLNzIySEJMWm9ubVcwelJhUDlkeWdxN1FrR255MTlBNE1N?=
 =?utf-8?B?cnl1dXhFL3RMQi9Tc3lId0ZQdnREcTk2dFV5UkZCUzdRTFVjQzNXWDQraEZ6?=
 =?utf-8?B?ZkRERkV0bTZHMnk1TVh4RGx5bDh1ekN5a2lJSkR3WXh5anBmZVhXdlExVUFP?=
 =?utf-8?Q?XpPpeAQo8umyCzWc=3D?=
X-Exchange-RoutingPolicyChecked: kdETJ8SEMlQ0jhJCQijI2N69nWln2/wyUxdObFVRmHERpTxC9xuwRgnu3CKoEtuGWBfPCM9it21Umux4lfmJ4xKpuoDTqwzA6VBGz0YsaCbSq1fn7oQ3f6lU0J/BefEJQIi5FZSq0R7I80yvJO+mVemsW6jN5rAd65GAAPgpOELxHBWogaKCQqL36UnUQqNMvROn9gct2r4xqp5SMIMF1kCUEOKZrf4SypLcaMj01fThcjau8hMBJqHClUlD2Oh+WRffOww4sepKQ9hrXWUSZuRv/VCHi3ZD5Iv9W1ALmxD7/ydcfzyJCe3OtNLSCVGcdw5p/rgH5Z03tA+fu646Ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c998c23-bfe9-43fd-afc0-08df5f6ab88d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:00:08.1703 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ByhLyQLsZiebqsMVLxq2krUiWW/KJ5NkucgSNsnGxaducqfB8pX8PCILZIhFV0rBjl0IpqCmWqvGwGHQpBDz0KYxy6zUhk5Rb0NAhdY3xs4=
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ilichev, Konstantin <konstantin.ilichev@intel.com>
Date: Sun, 20 Dec 2026 10:28:21 +0000

> 
>> -----Original Message-----
>> From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
>> Sent: Saturday, December 19, 2026 1:34 AM
>> To: Ilichev, Konstantin <konstantin.ilichev@intel.com>; intel-wired-
>> lan@lists.osuosl.org
>> Subject: Re: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as one
>> word on big-endian
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential issue to
>> consider:
>> - [Medium] idpf: missing READ_ONCE() on little-endian path in
>>   idpf_xdp_parse_cqe()
>> --
>>
>> commit 9b5e244e00af465f6534566eb513925cbf05f7a2
>> Author: Konstantin Ilichev <konstantin.ilichev@intel.com>
>>
>> idpf: read XDP Tx completion descriptor as one word on big-endian
>>
>> This commit changes the big-endian path in idpf_xdp_parse_cqe() to read the 4-
>> byte XDP Tx completion descriptor with READ_ONCE() and le32_to_cpu() instead
>> of two separate 16-bit accesses.
>>
>>> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c
>>> b/drivers/net/ethernet/intel/idpf/xdp.c
>>> index bd342de35c2e6..c6e147b38a701 100644
>>> --- a/drivers/net/ethernet/intel/idpf/xdp.c
>>> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
>>> @@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct
>>> idpf_splitq_4b_tx_compl_desc *desc,  #ifdef __LIBETH_WORD_ACCESS
>>>  	val = *(const u32 *)desc;
>>>  #else
>>> -	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
>>> -	      le16_to_cpu(desc->qid_comptype_gen);
>>> +	val = le32_to_cpu(READ_ONCE(*(const __le32 *)desc));
>>>  #endif
>>>  	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
>>>  		return -ENODATA;
>>
>> [Severity: Medium]
>> Should the __LIBETH_WORD_ACCESS branch also use READ_ONCE() when
>> reading desc?
>>
>> idpf_xdp_parse_cqe() reads coherent DMA completion descriptors from
>> idpf_xdpsq_poll() without a dma_rmb(), checking the lower 16 bits separately
>> from upper_16_bits(val).  Without READ_ONCE(), the compiler can still split or
>> refetch the plain 32-bit load on little-endian builds.
>>
>> That allows the same mixed-generation race on little-endian systems, pairing a
>> new generation bit with a stale q_head and corrupting XDP Tx completion
>> cleanup.
>>
>> Since le32_to_cpu() is a no-op on little-endian, dropping the #ifdef
>> __LIBETH_WORD_ACCESS split and always using
>> le32_to_cpu(READ_ONCE(*(const __le32 *)desc)) protects both endiannesses
>> with no overhead.

1. Can someone explain me why AI keeps asking for READ_ONCE() for
descriptor fields and why people listen to this?
Descriptor writebacks are atomic, if the generation doesn't match (it's
1 bit, it can't tear!), we don't touch this descriptor at all.

2. Are you sure one-word read with byteswap will work as expected on BE
systems? I deliberately limited __LIBETH_WORD_ACCESS to Little Endian
only as 1) I don't have a BE system to test; 2) LE system matches LE
descriptors, we can read/write it as we want.

Didn't I mention which patch to take instead [0]? I'm sure I did.

[0]
https://github.com/alobakin/linux/commit/45e099ffbd7f4a186ff07b11de6b6f2356d7a6bb

Thanks,
Olek
