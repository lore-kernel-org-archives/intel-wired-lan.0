Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B7C606A689
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 12:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=T8yzj3FH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AHf6ZtCx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5E52607BE;
	Thu, 31 Dec 2026 12:45:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7z_nkWuDZDJC; Thu, 31 Dec 2026 12:45:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0685160765
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798721125;
	b=G89uIQRyD5/bJPelu9xXVjsmh56iSycNA1Fg8pDTM2ucxqsKMDvAz3dRW1HmxmiogKIj
	 TjcaiwnoEbN2ZOHDFjfLklIeJ1g1yS4lGtaZV+EmdoMNAXRWu/uRjp3m2pIlkvMNiUaEK
	 BFj4qgvSrPhz89I2RxTn6XPub6UlJVKhoEcx1UwXMzO8cMvWfmlXq4Lkuggl+nIOfvjRL
	 vm+rfkc2HXps3SiDxuik9wBHZncstVLhB4rvpoTATdH5U7dq3TkCnibqR/5AfPy1FEcW2
	 ktIhY3WcbisjEhLh4z7CJynY3uWHiiPq+4u/wox//qwUdN//nCYiLz8vIrAd7Ih22zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798721125;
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
	bh=e/LyEEPjeKj69wCuHQyiOAkylg+wg+/AHZ9UARHq2NA=;
	b=n3R+aypyOWl34ECbIfpNFYrg8sAoc1Ndz1t40gdGfKDVShicggJ2upSbu4AC74rDExvy
	 RhOABgFRUSZPygPdU2GFoPvE/YnYyaPXUA7uDNYMOOxPQA/OvEn5YNEUPB1ynkf+tCmMj
	 rpBiRJYr4ijkSqE5G8Wh6ecY7IjkSr72gZ7vV5UstgSz5FZGWggJMvArzdklnWQuOC2C+
	 A3zrfLP4w/AGlzMFNP0sR8bsDC0OswskncuTx8VhCO1UQnJ50L9HIdK2zFUG1Kc6eqpvd
	 F5o0KQEa2y39fAt+WgxOHL2SmuUiZxu/KbqV5QA2WKVNip+NCV1BYufq9MvdliK7wMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798721125;
	bh=e/LyEEPjeKj69wCuHQyiOAkylg+wg+/AHZ9UARHq2NA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T8yzj3FHhyIbZIy6uZshNOrCk/tURbreC73Klbo289ZB+gD7we5F0/3NkrWpIGZjg
	 YEpSuwK8DnVdbpD5LAx+cRCCFWBCOiLfbMP5LjcB3/04TR5aHuYDbNV3DfVfeZxRpa
	 3dQ/WpqwmnpEM/bOKoFvF89qGMzvdbg9ULMrYitEqoPc/wo7xy2rMxZzQm9Cy37PJw
	 o7aKmzS3r8LGVSfguCwPwaSIRw9kv8T7UVkEWLG4izixyJtqCFxhxh897y6HoeD0pt
	 jrRYmrVMt7V/HCtm/lzrlZ7Pp/ouBMBx1YLf2PKMqxL0kxWVQUpacKIpmoESraVY5I
	 RWMMRYSc8++PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0685160765;
	Thu, 31 Dec 2026 12:45:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FE88E2E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:45:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1603380BA6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:45:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PHtstd5AeVra for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 12:45:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0996A8083D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=AHf6ZtCx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0996A8083D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798721122; x=1830257122;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=e/LyEEPjeKj69wCuHQyiOAkylg+wg+/AHZ9UARHq2NA=;
 b=AHf6ZtCxE3kodPVN2z5PrSFttZN+yu2a0hOuLCkUn1QdBLsWk9+dKUos
 9LSkkDDCMzcxcXFPt2RzL9uamz9WS4J2fN4t3pUJJinbBdVvi73TZ1D8O
 hJqexyPOIjq6+SvVJYl1tnzKl0BxDZiLJASzDRy4GXfkLdA77xETMBb2v
 Kk592AcAbHaTblkRgjbtT5Eu0B6F+tbbd7+sXdKVSMLOD8mamIQDu9+Ct
 LEdxueP5gwOi9WW4x/4t8WHEltCLHL3n3JHG/k+4RdGQUjwOrNWEIDFfR
 kc25tL1vmoCKmCViSiYYWcYJYiORKrwCuPBd5yXch2o9b88znONIsZLi8 A==;
X-CSE-ConnectionGUID: GTgnmHt0Rfq5q/4zPqxf1Q==
X-CSE-MsgGUID: Sb2wy00qSgebBohnbbgWvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7595593"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7595593"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:42:30 -0800
X-CSE-ConnectionGUID: iBWtJXhATJSEXHQswpsAJQ==
X-CSE-MsgGUID: lCAND1+UTOW9P53sThRwPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20853519"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:42:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:42:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:42:28 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.21)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:42:28 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by DSM1PF21183B112.namprd11.prod.outlook.com (2603:10b6:f:fc02::145) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 12:42:25 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:42:25 +0000
Message-ID: <a57f5f4f-ec91-4abe-8060-e1568c4a6463@intel.com>
Date: Thu, 31 Dec 2026 14:42:20 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2 1/2] e1000e: introduce new board type for Nova
 Lake PCH
To: Dima Ruinskiy <dima.ruinskiy@intel.com>, <intel-wired-lan@lists.osuosl.org>
CC: <anthony.l.nguyen@intel.com>
References: <20261123183956.1177222-1-dima.ruinskiy@intel.com>
 <20261123183956.1177222-2-dima.ruinskiy@intel.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261123183956.1177222-2-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::20) To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|DSM1PF21183B112:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a11a016-7743-4924-875d-08df673b859c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|261223233116899003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|6133799003|56012099006|4143699003|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info: SVO1pfSDBhPQfWqcYg22RZDbaTf4koID5NMS85CNy1fJHUhq9608c/tB3CfdRs+owtJgQiWy3IVOUzNRgJxhg8fKhGxaZ5tXTQwTjwTo56//Lt56F1hhDS/FvARnb+GJ67d7qm8Q36GigNA/Igfv6AKQrCZP9oH0TGMEdGDehGnjmuPcCJ3dKNsmn3WmT78081itW2VuUp4cWN2PR/XF/DBw6GxEpqocsPcesEO7w/HNKY8AWikf3wx2JovyUk7oQDN3LRA+VBUy6w+JcvBMO+Pcph3GGMqkcwF3bD+JXOlh6XRtuT6/nTAH0uiR3Vl73yHVMqDoRXDH38JBVOwx0i6vbksHrRqBKmLrxVIEIzYEJTM5oeD4G6RID5rzGsYh+hxcySaVlRi6NlsLAn0XZLB8sZZbDtQWbOcFfTvp6/acwlgvnTqwLsJ2xvSGN+K1ZOysVv+7DUHaOUIuAskoYMGqB9ieNLa7Z10QoC2cuIM5gZ/w2pcVG1Cg206TWrs9Iw70LmizRErqPBjdHUL/DVqHZIbG9acqU9b9HKvKO2VyycXQSESCXdPM33hGhxBYmJ2//Nofj8rXRUEAnEismbAAnNVa1NQ/QyaTAsgpDmES05x8Q3QkkroAZIPdUxOT4+P6szM4+M14at+9bJFCLu3phZQP5BDQJ6+yOf4RGvA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(10067099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eDJLM2NQSERyZDFjQTR1YlRhZEZTUjlUZUFJeHAvTGZOWkU4OFpqUmdST1dS?=
 =?utf-8?B?dTd5L01TMTl5NFN0K2R6c0NtbTB2eFhZM3FobVY4VERsWDJIWVQ1aW9Kd2Qw?=
 =?utf-8?B?dXkrWm9LWVROcmRZdW12RCs0TkViaFZFclNCYW5iU0VBdzlYM0d3TnpFK1h3?=
 =?utf-8?B?NkZQQWZUWlJQd3A1RldIKzVWdGNYcDhJbjlTNkFSbDQ4bDN1b216OU9LVGZq?=
 =?utf-8?B?TWNkbzVFajVJL2x1ZUFUOWJjcVpLeWpNSWlBdHZNNExTcE51d3pQYjVYbHRP?=
 =?utf-8?B?TFZ5S1QvV0pjNkVwYjcwSHM5R2cxQ3BpR1ZZbExXdVVaVGNCcmgrZnZ2VEk0?=
 =?utf-8?B?N3lqdnJQZXFtM21YS3pmNzBqNVArRzBQejNWNmNNSlBrcnRJek13cFllZzFE?=
 =?utf-8?B?MFlUM2NEWnBJMm0wVlhxVFZMOG1ydGhZeHkvd0FQV2lsZ1VuV3grNXZLWUh0?=
 =?utf-8?B?bGFDWkpudk1FcC9iT3JGVHNvVWh3eW9PVXk0d25LWmlhQWtGcHhBY0NVUEF5?=
 =?utf-8?B?MDBpeXpobHZpU05MU1NzQjQ5b0hBZVZWMzg1SzZPYzJsRDlDS1Q0RjEzaFVp?=
 =?utf-8?B?QU10YW50djZjZHpGemJ4Zzl4U2lVbFFvc3ExNWNPdjMzWTBuSCtpSGxaRzBW?=
 =?utf-8?B?bkNHSmlKalVwalE4RnNaV252NHMxWGdSNElWbjRXcHdOZjZJeEVUOHNTZmVx?=
 =?utf-8?B?MVBxMm1jMzZlQ2pSLy81UWw5bW1CaThOdW1WZkovL0l4TkdybkN5VE1jWHNl?=
 =?utf-8?B?dTBGQUNIQTZ5TDUwbE5IeXRIT3Q2U2tKbjE2UTIraDZ5NFlYekNJVCtrS2dZ?=
 =?utf-8?B?dEJKamp6YzE1R0JSeDN5N0pvYUNkbk9mNnp6NnRwUk0vb0FPMTlYejdPNzJP?=
 =?utf-8?B?TVRUVkUrRFIxZTI1L2dyekQvMmdIdlNUQW9XTW9obUxnNXAzVEszU09QM1JX?=
 =?utf-8?B?Z1pBM1MzMnhLTDNodVVNbFM2aXFaODZZZkdmVXY4cEk1WC9TRXMySEtVenNq?=
 =?utf-8?B?a1dmcUpEcmZQZWhxbEdna1l4VlNjeDJNQk0rL3czTmNKRlZaTlcvbDFLYTl0?=
 =?utf-8?B?K3pqalB0Yy82eWR6K29tNi9XWWFyc2R1QklJYnAyZ25tWElFQUlzK2t5aE9D?=
 =?utf-8?B?bVI0NFRIZ05WOE9FNUJWSkJzVUh6RU5VZDhPNWJUVlNzY1pmamsxVFdCUEhT?=
 =?utf-8?B?eFVDeG40VFl6SVhwRVBUc09pZ0JqYTNlbUhjNHIwamRuZDZ0b2JhbklYS3ds?=
 =?utf-8?B?a0F3ajRqWGpOQ3F6N3ZiNVhUQXh0TFVNRHpXWVhMUTJScFJUNWFURGlGWm81?=
 =?utf-8?B?WldoMHhPMnI3N3FSSWN6QXY2NkF6QXMrTDBKSjFiWkowUzBtQ2J3dXVPd3lX?=
 =?utf-8?B?anVpTThCMDZXSCtkbWxJb3BRWS81S0pRZU4xNlovQjN6RU5UZTFlTjZQRFpj?=
 =?utf-8?B?c2NOSDZwY29vSTJOTnJTZW5pTE5Kbk83ZjBlQ1ljSWNIRGp3WW54aEFFR3Bl?=
 =?utf-8?B?bkRYWFJtbm4ydDV4eWIvZDg0bGlzYzNhbi9xU2RQYTIxNDBiRjdBWXRPUXBX?=
 =?utf-8?B?R29lS1pyRDUvU2t3TWFOUnBaK1ZwMkNGV3Q5Wlp6WldrdUNISHF4ckswa2VC?=
 =?utf-8?B?dm55Z2J2NFdRZU45YjhXM0hKeTZSaU5iUzNwRnFENzh6OTRkTXVyWlAxQTBy?=
 =?utf-8?B?clczUmswYkxmdFZYYi9mbnFmK2p6dy9MOXNYbWVmbUI1Yjh2WDNTMUExYy90?=
 =?utf-8?B?MVpwaXB4ZnZreTd2VGhyTXluenBzNFhRNFVna0t5c0ZxbW5maGdUbFVjK3Uy?=
 =?utf-8?B?b0tvbHAwQkpuWWx2VFhJYlMvYVl2TWNUT1pQd2tuRkZOQVFjZGYvUVpnOEdm?=
 =?utf-8?B?OWhuRUdiVUhYbzZBQXRkSWVUNGc0L1IxNGZtbkhyMWVFellXN2FFM1JLbDF4?=
 =?utf-8?B?Qnd1eHdMZTA1a2VybDZtVEVnRzRabVdIeVluVFB0UnRSYjZQUXU0SUkrVHhE?=
 =?utf-8?B?S1c1T2c2cXJNT2NVaXk0SWlrQW5TM1B5bFZtNUk3QXBPOHR1WXlzdDRqV1Zs?=
 =?utf-8?B?aVU4Ykdwdk4vdE5icVAwVVMvNld3aUNXOUpudmpmWXdobC9FbnBNRkJBRWht?=
 =?utf-8?B?NUw1NHlOWGFrR2xQTTNocWtJUDNFSHEwa29PekJ6dzRoRHFINWRpOG1WKzVr?=
 =?utf-8?B?eEE3MEl1Nkl4N09kYzdweHk5UHRRNE0zNVAyQWhDNFd6bURXanFlWDBBaktk?=
 =?utf-8?B?WVZzT3RNRi9HS2hCRUE3TWM0VFhwMTRjZDFDdkcvbmlMdSs4eFhYM3BmMmV5?=
 =?utf-8?B?YkpjaysvMEUyNnNwd0NDRzZXcVNQQStPUG9yNU5KVHBxS1NDUm56Zz09?=
X-Exchange-RoutingPolicyChecked: bwSPBz7N2IJmjnqflN58sVrttfktSwFAlW/za9HDeNBtTohMsITdGqsd7iA2NEC9VyZ6ScM58Ro3SLtYgpWH7BaWUKr3M2ojkMankVUR2080xQutNxPlyEyLtn/BIhlh2YNeCyvxPv0R3NLwZ48KKhuRt5oa9zyzPnH0gT6PL4mg1WcYCF2Sh9vu27FH3Jnf7a7t8nZwo4cRDhoO8CIARzRWkdGr22hVFsbtysP90sJVmCOcUayrRsq93Iw6SAWXjJuVtSnvcDLaP8MdY9/T8QhYtGHrtT9xtXIkQJ8JCzOJrnypF2mYd9VkzEdbEciNg2LvoPufCY7KhdEIGNWNgw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a11a016-7743-4924-875d-08df673b859c
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:42:25.5132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eksUduF5aAMg8Q5HhZGLD2FJsP876MfnTjYEtrSvVV8FgwC8NNuM3RuuRWQ1TFzIC97TNeudAO6U6LVjgH9RZw==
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23/11/2026 20:39, Dima Ruinskiy wrote:
> Commit 1fe4f45ea461 ("e1000e: Add support for the next LOM generation")
> introduced the e1000_pch_nvp MAC type and related device IDs. However,
> without a new board type, the device IDs were not associated with the
> correct MAC type.
> 
> Fix this by introducing a new board type, to distinguish between Nova Lake
> and previous generations of LAN devices. This allows limiting specific
> configuration flows to their respective device families. For example -
> the PHY access retry workaround, the PLL clock gate timeout change and the
> forced 38400KHz system clock (SYSCFI).
> 
> Additionally, remap device IDs 0x5510 and 0x5511 to the new board type.
> These IDs were originally reserved to Lunar Lake LAN, but never used in
> the field and reallocated to Nova Lake platforms.
> 
> Fixes: 1fe4f45ea461 ("e1000e: Add support for the next LOM generation")
> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
> ---
>   drivers/net/ethernet/intel/e1000e/e1000.h   |  4 +++-
>   drivers/net/ethernet/intel/e1000e/hw.h      |  4 ++--
>   drivers/net/ethernet/intel/e1000e/ich8lan.c | 20 ++++++++++++++++++++
>   drivers/net/ethernet/intel/e1000e/netdev.c  | 17 +++++++++--------
>   4 files changed, 34 insertions(+), 11 deletions(-)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
