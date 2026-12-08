Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C43606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 01:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RH7NL9OK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JcecuUKT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CE5D40683;
	Tue,  8 Dec 2026 01:37:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DrIPNZonU599; Tue,  8 Dec 2026 01:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 20479405E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693817;
	b=mKt3lcSLdTzgSjyLSPJZzAOsVf/w2BcZPanr6wI15BcvfAlCvDRF6E1umH8Vv0OKW0lj
	 19Rrbs5HPFOk6qVjn7jO/Xrvrcy0MUte8OPutKw8pnXRaQFw62JhkqwIOafPuUOFLQOJ9
	 VcdCPdUAmG5NkW3R+SasxY1SYzsGfuSvJPlEaZNz27g4BYhIIKxl3CbctNwQr+KM0AG3f
	 FwB/MzvsSzGYKFD3nyKE5Pd7Q7+sifMuOQJqd/u1da8le8gQBCbpTBjFVGEmcA3yU8Ed5
	 uhMvdDL+eQmurOsX2Wvdp7ZEHSlXvcshiotRaeqpd2vY9tfGzOGUHI/X0i4WyVDfsCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693817;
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
	bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
	b=AukERoJB1qu/oEUMnbsESsMNhfOZ5lXhT1m04ArjqLoRz5cUgKvFM7NfeXs8IWV1OGrf
	 uz+Q+oDnAl12tUnhcl4YjBTLwKzgHxIv4P/lw5W9LkkymErEQdvwjrLt53dAUHTGTTCma
	 2NHg3JYkWkNaBvfFQM2tqw9n5cxQve7V3AjmOIr+R3FsMppNZImQ6+8JUOpxtn3YRMyp9
	 f7wL4S2Zxgaakharwfy5mIlUwLcLELGNcOoNoXs5uqn+lVD4VI26slbfdH1slf7BWsbv5
	 UeDXMk8uNN3kinZBSESKIE8os4W7wBvDr3g/ifoKDXwm/18u87ZRMo51KYHKbVkPB2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796693817;
	bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RH7NL9OK83ZSNaOd0oSO5vA1xxb5lNLM82eOyjFvCwVq3WhJ5wSBux33kskTO/5Hs
	 nq28GdFEIuWcqFbdI2/ti+eeyJB6UqH4naEE0uKFVwcfiRxSaFzSX2WOZ+ysSNKMdW
	 c7rvXwDMyaLPc3l0+lOO/4e2JEaLcFrIhSL4Kai7XwexizHOumhz3VLQKqbh1GHh0S
	 qmnKqh3sVz4tbDB5CxaYBpJXVO1+Y280H+EBwhpSAj/I+21Kq/CVahS2w5jBKRShRx
	 OAwQG/9wLvk+PsjYVtct0C1BK1T7YhDE+DFcNvYS4GIo4neuJ1Fx+bF32DrsDy3PzM
	 n2XhRJhE9rjMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20479405E3;
	Tue,  8 Dec 2026 01:36:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9FD5109A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 01:36:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8FC35400AE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 01:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YLHcgXjt6wn8 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 01:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 041324007E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=JcecuUKT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 041324007E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 01:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796693815; x=1828229815;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
 b=JcecuUKT3W3uwmrbW2PZzM9TcqcGNUMwsqpJ4HQojlwi4srmRLcmWbHX
 5W81sLqXLK3pbWG8RVmRP362FUJrD9gBwuSMzr03981BNAkx9SjwFkvKA
 2e8GQJELBxSm6R3GJCg8V0NogZgYzHJIzMEC3cQSV+0/d7q3w8tGOR+m8
 rhaiPHAfG/xToCQPmAxPTLyh/9TY72BcOGe7gkZEv3twHiclv/D2S4BFS
 o++VltwlOqoTfJ1rOdfvupyQhd9e4alhRZMpJdL8WcAjvSR6BdB7u+/2h
 zQZa+BneZkg6TdZhe2PU4gNqJPuhbXxFPEXuKZQD71AyUORxzRvSR/kpU g==;
X-CSE-ConnectionGUID: 9AVYm6cBR0q3FPLlmq91Mg==
X-CSE-MsgGUID: VccuhMz7Rc+sVuKAEkpTgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482431"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5482431"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:36:52 -0800
X-CSE-ConnectionGUID: 9JgrySo/TB+525DiiPwBzA==
X-CSE-MsgGUID: C0/P/N/NSAO5ZL3SikBDQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14644310"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:36:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:36:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:36:50 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:36:50 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:36:43 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:36:42 +0000
Message-ID: <c1fa9b49-66dc-4802-bdb8-fd0f4c85b176@intel.com>
Date: Mon, 7 Dec 2026 17:36:39 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] igb: only pull the Rx timestamp header from the
 first buffer of a frame
To: Cyriel Ladriere <cyriel.ladriere@gmail.com>,
 <przemyslaw.kitszel@intel.com>, <intel-wired-lan@lists.osuosl.org>
CC: <netdev@vger.kernel.org>, <kurt@linutronix.de>, <hawk@kernel.org>,
 <richardcochran@gmail.com>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, Tjerk Kusters
 <tkusters@aweta.nl>
References: <20261127132804.975014-2-cyriel.ladriere@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261127132804.975014-2-cyriel.ladriere@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0111.namprd03.prod.outlook.com
 (2603:10b6:303:b7::26) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|LV3PR11MB8695:EE_
X-MS-Office365-Filtering-Correlation-Id: a814fcbc-7a77-4d23-9516-08df54cbb655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|260925021911599003|260925021311599003|260925022911599003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: jY/gHcxVqtiDJ8wrnkEX5dkF919MlhhneGQHGMHNQJCVNf9FJ2NZjJQWRm6kync1qLcnegqOaNG9k/nLhlM3eM4pQGYe6Pbw/i2mO7NWMZKaBsqfAueDqNDQPJfLz6Pko3G9wa1vXcm61syFbzeZZB/QgDIwr/LDF/gd2RK8LtO3n/tBFBHy+iVb9zTc6YmyZ2voHTM5lo90vM0sFoLGIQqEK7KJI1Be5GSGUSGrrBr+pBdBbR9Hi9V6Bi7CBlwr1jWjaWn3KU/MvsA0wTU/SRCWJsle8B5MBvzm1xSWHy1Zsoq76hQz/KNGnjPTiMA0CN+BqRCXsmmnVP+Nebw+23+F8YR5l29YadlwHRXj4wIb6mFTku4RFE6tLu37Kr8JqBbUBf1BR4AO8OOQcjK+Gh8WJJ7Tt412+6dlx4SmpA9TN5pq4vJNzNT9QffEPD4Hp0JkgYB8iese3sRNP2MMMecnrtYAIwL9d8cdkGtkJRHDcDH+DHAR5UOQUzzN36o8S6zS3MPxtaThHf0OSbxKQX5I48wt0xhpM1vm0mlriD1xGacYZ9wyhzOs4OSCHBVjCJRL/mkMVciQq6svjqmmsTOk3B2Eh1psLqOXqHwbdfZtJ0y+d+mNwKPt7wsDjraS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFA1bitPdy9ETEphS0o1cDlaRUxra0lsRTZEVVYyK0ppQVR1MVBSUjlLVndL?=
 =?utf-8?B?MTNsTHh5OUcxaWlMdDFqUHg1R1FTODlRZ09aWlpiRVRuVXM5dUQrVjZiblZG?=
 =?utf-8?B?Z3N4cGJMb0tjdGRMMGljYkNENm16cDEyQ0JWbThrOFgrSC9IWkNRa1Zyekov?=
 =?utf-8?B?MWhEWHpYM2RmcDJqdlRCb2dtajlZdkZHNDlFSFN2dGdQcGlNelZ0VzNoamUv?=
 =?utf-8?B?NDQ4N09FRTBGWnRQNks1V3M3U3FGVXIrYllhZGIrbk5ZMzJxeFc0OVkyNHRa?=
 =?utf-8?B?emJiWXhOUUpJdzUycVJZcU1YQ05Tc2Uvdmo5LzY1SWJXcFhweXZSRHFKMUlw?=
 =?utf-8?B?MWNFU3NlSzA0dW9keGE1ZnV5VUxwSkwvQk1JamdWeUpRSDFMQXF0SWd2RU95?=
 =?utf-8?B?ZVZFRXlMeUxxOFdJWVNlV0Z3VmhDVmN0aHRYQ0l6bUdvUWJlVEdlRTdQUXVN?=
 =?utf-8?B?TnFJVmJiYkRXWDNqU2JHNGZRbDFnWk1leWxCUjU3U3dzYTIrUHhTS3UwQzdH?=
 =?utf-8?B?bkN1ZlVXY2pRWTl0M3NtREx6RkJTT3Y3Zlg4Vm95UnJ5VHNtUmFEWVp4WE5O?=
 =?utf-8?B?TlZmQ1dxanJOTVMxNG5OVW5xeVhnMk9rd3ZXNGxxOGQxTzQ4MjIvRHBXSmVE?=
 =?utf-8?B?ZHBvZ0xoWUVIZHpEc0R6MHRTOFgwVC8xbVAwSWoyb0d2V1FZL1FCL1RyWkh3?=
 =?utf-8?B?N1NXem5DVmhMakltbk43Q0RnNTFhNjU2WnA1ZFZPWUwxbjlxUkRMNWJnR3pH?=
 =?utf-8?B?TFlXZytTSmNhc3BlK3ZleUtTbnpKRklRQitxVEc1VXgzZmRRYlhScmJuZ2N5?=
 =?utf-8?B?Q1J2STRNcDhEMmV1d21Zd1prTngrTUFhTkNMR3I2YjBUZW9oUkY5WWp0SmV5?=
 =?utf-8?B?ekhObVBNbjNBbVg0WE5FTGxicjE2Zk8wS25Zc3VXT1MwWm1CakRJN2NwU2tj?=
 =?utf-8?B?eDA5ZVRFZmJsYmZKdnVjMi92aFhka0VwMnBjY25WU1pXRGZ4d3M3NGk1TEZ2?=
 =?utf-8?B?QkN3dmhIbmpVOU9DaDdzWGQ3K29qM0JYZDRWN2NIa2FjcHZUcW5VSE1pMEVt?=
 =?utf-8?B?SzJiNlR0ZHp0QUVOUHpRaGhjdUNmL3FWSFpMd3VBcG1aRitoTnVxcnVTanVN?=
 =?utf-8?B?WUFxNGZieGJvRlgzMnpYejB6akpidyt1ZUt3ODlTUEVQZjQ5d0hWSW1MTnNj?=
 =?utf-8?B?TXpjQ2RiQi9mWUh0R25zOGoxSjlZbW9RMld4UG1ublQ4V2RuaGdWSDFFZGNC?=
 =?utf-8?B?RWNBQmROelNDMENuYytPRzZHd2ZZcUY1TVJ2VzJrVHFWVkxuYXl4MnFCNGZS?=
 =?utf-8?B?czJxYmpNN0ZsYXFkTEp0T01rNm5OMWo1Y3JwR3NsOC9raFcyTFNhN1ZTdU1a?=
 =?utf-8?B?b2ErU0JsdlZ1U1djUkpUbVIrNGlERzkwQ1FZLytDNzFmYVBhTTFnNnhnd3Js?=
 =?utf-8?B?L0EwanF0a3c3TndpTHVsOXdOeGFrT3VuQ2tvZDhlanJUdjMreWpzYkh3VVZ0?=
 =?utf-8?B?aUlRUHZHRG4wTDNZSk9OMGJSSlBNS1VqSWFuM2hKZVd5VnpkSnluUW15ZzFL?=
 =?utf-8?B?YXpLeHBCcXpqRTQ2N1F1bTUxd3kyQkh5VmJIV3FLbXhvblRDZTVyZGU4OWdU?=
 =?utf-8?B?RTVXYmQvekNtL1RQa09uNnloalpja3haYlBYekx6b0d4TkpWVEFTdDMxaEoy?=
 =?utf-8?B?c3ZKOXpETnRuTkN1RFk4NUdqMDF0eEJnelV5MnpYS2h3UUlLYjIrNGZDODBu?=
 =?utf-8?B?WUh6dXBtN2Ntd1dnMTBxY3JMdGsxNFk0OG41THlKZk5NQVd4bU02RnhpZ1NX?=
 =?utf-8?B?aGtvdkx5YzJkR0ptRkNzVm1EMGd3dDhobWNDdjhmbVdEVVIyK2lCclNLYWRL?=
 =?utf-8?B?bjRRcEZpeXVZZTNRcmZNdGdaY2ROM3VWKzJUZEVTcXkzZFRKTmxVcys0c2p2?=
 =?utf-8?B?aysyVTR4ajBGSnRZWVA5VElPZHdkckJYZERFc2NWRkMyNGJ5OHE4em9zRWt3?=
 =?utf-8?B?TE44OGtYcGo4SWJvZlB2dFBiWjhJd1EvN2Y2ei95Z1AvcUN1TXlGY3JBcklK?=
 =?utf-8?B?c3RMUDd6c2lFcitkSy8wd0txSUQ5dnpKT1ROT3ZQVFd0VkFKNElSelF1WEpH?=
 =?utf-8?B?NWE2Nk5obGU2RjNhTFBrSGFEazJGTHlTNzZINTRTaWQ2RDRnL095aGhpZkdq?=
 =?utf-8?B?dE5ZVDc3c0xrZEgyTGJaMkJIV2Z5eGhGSEZwSUJBMDAwSXowbGR6L2pSV0pF?=
 =?utf-8?B?MHlJek5lck44Y04vS0dqYUxqRGdkdHBjRGt2SW9tVTVlS0d2UENOVkJqY3Fr?=
 =?utf-8?B?Ny9qcVB3WTFRSm5SMzlQdmI0VGdueGVBTlExaVZhU0JwT2RtNC9ydz09?=
X-Exchange-RoutingPolicyChecked: oLIKrx+14Aj3a7GX8X0UZzx1T9FUaut3blGn2ATnXPnTK9vMzfr/HB3yma2f147piwgV/Q8TtPWk8OZs+hnQDbjYIAgKg8Ud9+pochYf/TcE0fZOLDi2uA4k3sBEOj6OSuOUE5qXZ00w+c2HeG3PiG4AmjSwCcB2GlzKm4law3gb1+YAyJEpyN8McV6DKExiaVDBZG5GPOjsBm+EcAWo3zmwByB1Ppm4qm1l+a5LZNAS9cYTds+YUge+FpyhziOnlnS19gd/TZ1LwJ42jL7qQ3UDzZ7DXFKhZz41PQi7pyvt8qQGbyXUlh+b6lePIHpN41fchLnzGoaInsxgZMstIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a814fcbc-7a77-4d23-9516-08df54cbb655
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:36:42.5413 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 43mKNtPqt4KFnHxGSlXFIsfDXwG1I1cGWDibwmK1V9qYT8MBD/YhDzewEsIvFxYpH2Dq2NPOT3YRWHdTi8ZnQNtYbOfa3JUgqtkm9D8Ypxk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8695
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 5:28 AM, Cyriel Ladriere wrote:
> When Rx hardware timestamping is enabled on 82580 and later parts, the
> NIC timestamps every received packet in-band: it writes a 16 byte
> timestamp header in front of the frame and sets E1000_RXDADV_STAT_TSIP
> in the Rx descriptor.
> 
> Since commit 5379260852b0 ("igb: Fix XDP with PTP enabled"),
> igb_clean_rx_irq() checks TSIP and calls igb_ptp_rx_pktstamp() for every
> Rx buffer, including the continuation buffers of a frame that spans
> several descriptors (jumbo frames, e.g. MTU 9000 with 3072 byte
> buffers). igb_ptp_rx_pktstamp() is meant for the first buffer only; its
> only validity check is that the first 8 bytes are zero. When a
> continuation buffer happens to start with 8 zero bytes, 16 bytes of
> packet data are treated as a timestamp header and removed from the
> frame. ip_rcv_core() then drops the packet because skb->len is smaller
> than the IP total length (IpExtInTruncatedPkts).
> 
> The drop depends on the payload, so retransmissions of the same data are
> dropped as well. We hit this with GigE Vision cameras streaming 9000 byte
> UDP packets to an I210 with ptp4l running: about one 4K frame in 700 lost
> one packet; every original and every resend counted in
> IpExtInTruncatedPkts, and a capture on the interface showed those
> packets exactly 16 bytes short (8994 instead of 9010 bytes). With Rx
> hardware timestamping disabled, or with packets small enough to fit one
> Rx buffer, no packet was lost.
> 
> Only pull the timestamp header while no skb has been started for the
> frame, i.e. from its first buffer, as before the commit above.
> 
> Fixes: 5379260852b0 ("igb: Fix XDP with PTP enabled")
> Signed-off-by: Cyriel Ladriere <cyriel.ladriere@gmail.com>
> ---
>   drivers/net/ethernet/intel/igb/igb_main.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba1..24be1f37cc6a 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -9068,8 +9068,12 @@ static int igb_clean_rx_irq(struct igb_q_vector *q_vector, const int budget)
>   		rx_buffer = igb_get_rx_buffer(rx_ring, size, &rx_buf_pgcnt);
>   		pktbuf = page_address(rx_buffer->page) + rx_buffer->page_offset;
>   
> -		/* pull rx packet timestamp if available and valid */
> -		if (igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
> +		/* pull rx packet timestamp if available and valid; the
> +		 * timestamp header is only present in the first buffer of a
> +		 * frame, a continuation buffer (skb already started) holds
> +		 * packet data that must not be stripped
> +		 */
> +		if (!skb && igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
>   			int ts_hdr_len;

Tjerk has this fix in flight already [1]. Also, from his commit message, 
there's another change (his patch 1) that is needed.

Thanks,
Tony

[1] 
https://lore.kernel.org/netdev/20261120-igb-rx-ts-fix-v7-2-63b03045978e@aweta.nl/

>   			ts_hdr_len = igb_ptp_rx_pktstamp(rx_ring->q_vector,

