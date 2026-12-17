Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD66606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 17:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tYJ1tyHM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fjSG2Gnx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC9FC410E6;
	Thu, 17 Dec 2026 17:25:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IcHz0DjAYXlx; Thu, 17 Dec 2026 17:25:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 06164410EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797528338;
	b=p1QohWCuyonFbusIBaHRdTGdYzuWhySQWvNLnDuP5evtFFdi7L7XMt38rSAmZxJkoRpF
	 IWy/iMbMxcwK+Llh0BIDjCo08iIXsKBZH7XMbj3VVTibWJP/9JUgw9rkVeV2wjOW5sDkW
	 YWuwFUD+OXxWnJoF5ZiXVRglv6vQgJlfPRdAzfLYLSGgyKOPAmvM2qrxjeaKkZrxgxXxm
	 v6LLLDL7KI5izSknFaqDL0dXfKZLsf7vPt4sA1xWpY6H1L5Yu6dhxQogu22Fb1E9wckl+
	 tsTnS1wHBAEd4jNMsev+pQPgsjo8NIn1hYjBmNuTUaNjT/SbRzdlU65Ptiax5iNgHFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797528338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:From:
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
	bh=+grljn448A046b94zSyaASgvxfHeTw3l14olZE4wN9I=;
	b=McCHjk+A6R2jJc2DTUSd6CR75u0XMZBCRfEj9A4MWR4kzJUycutlXgGABKOk8+Hah6tC
	 EtB1vgaI/625E7kEzo8ICFvJV1O4cQh2aLWiGxvgOFEA6mBGje61M/LTD8ZylhAvkBpv4
	 kV9i04vwMFVdUP/Grl1x+hVyXY55jNagNJg2b1rpagE+dhwfCAVy584mZLeZ3p8O1wbUe
	 CyO61Ays/MeNMHUdQ2gC78pM0uIc3d8KaUu12CgiPZOlRT3MQ+UEAQpaoXeOqpInhesVn
	 9M85wrgC7rbSGPFpj3MjDPtvM5lg3sk8sjKrThBstHyEJnFWruR/rALbPq2QGdYiaJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797528338;
	bh=+grljn448A046b94zSyaASgvxfHeTw3l14olZE4wN9I=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tYJ1tyHMI/ZnjBkZBTeeWM6QkNMX2aQTQsKrmOi5pQUJJAyYxr3iLlfgI+Yr7kTK4
	 Fv2K4zuuiMQ5+y2vKIRUPDPVBoSCXu0BoaPe4OubRV3a64V1bVLUaQq7cy2dVZ/ECc
	 8h/rJCp5bfYEeQn3AEbhBrFGT+DM56XovytzL0om/b6Pw+S0EMn4os9ULdOBSPNa8v
	 4dLRBFNiHmneJIiMpZDf0GvYt5xwQXhsXQK1JNnKDWhlpNZwZtaaL672KPi1tpJHmW
	 IcLzBp72+Kiqz+0l6G1bCMcpiKe2kbWFpTWsOYL4Tm5Pu9a4e5EXXXaEHj58GJQk0W
	 hzBSmn4BDkpbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06164410EB;
	Thu, 17 Dec 2026 17:25:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2CA1E5C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:25:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4DFC60F56
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:25:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9hHPows4gbTX for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 17:25:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D15460F39
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=fjSG2Gnx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2D15460F39
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528337; x=1829064337;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+grljn448A046b94zSyaASgvxfHeTw3l14olZE4wN9I=;
 b=fjSG2GnxT09KJtmlvR3QjETaVTH9mbTNjHAYur2TdwLqqQoaybol1b/e
 N3Xc5WjNN0VWgovlssoly0V3PjwZRWUKsPZIojio/D9thyYsqbhu3Pib3
 spBdAZ1WB9oWv3dtnw7x2mCf4SZDlaDx9/w0aeB9synuRc5g332jxToG9
 krQEcN5VxRfCXeg02Sli8Fh4Kt9vKloI7hGHkyv2whzzPGSngurocbIoN
 dlqSjsgET2ocJzVhRfXzoA07Rftdxx5I+ZaTNI4SG8HhuWp0ccADn8eG3
 Oqwj3+4HsaLDwpHR3XNLrzSKkmp0twb1XHy8evK9CG4y4h3l2Z09cF0By A==;
X-CSE-ConnectionGUID: rJ4OaPQvQoKyiRMD1I1YsA==
X-CSE-MsgGUID: TwpoBr2xS9+NE5WRJbxUMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6669156"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6669156"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:25:27 -0800
X-CSE-ConnectionGUID: X8/NLxz/T22s8uyty/EzZQ==
X-CSE-MsgGUID: vkik41+ARyqlZwQBtyQINg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17651168"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:25:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:25:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:25:26 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:25:25 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by SJ2PR11MB7475.namprd11.prod.outlook.com (2603:10b6:a03:4c9::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 17:25:18 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:25:18 +0000
Message-ID: <eb56769e-e248-47cd-bd1e-6978f385e2cf@intel.com>
Date: Thu, 17 Dec 2026 09:25:16 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
 <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
 <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
 <2158c0c6-5703-4962-961b-7a20f877e575@intel.com>
 <5f4e899a-f7cf-4a97-94b0-44dbb7762054@linux.dev>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <5f4e899a-f7cf-4a97-94b0-44dbb7762054@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0240.namprd03.prod.outlook.com
 (2603:10b6:303:b9::35) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|SJ2PR11MB7475:EE_
X-MS-Office365-Filtering-Correlation-Id: 058465d3-091c-450b-9f70-08df5c62b86a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|6133799003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: HXLmBucxGbP5KuJcz3Ubrf6fPlUvD6M+WeE+xuCXvN2Ds4VOMcsk8F2YWN2fmMuJV7/w5KXp3qUvnQ9c7uyhbAj1wph5+EMgcTZNq7MMEG9EJtY0EcG+AtPc0Eiqte3woX1U5FP1ToiDg/XTMXnMQr2eukRyYk+znEYcowHz8jUcaEVUjkNBq3J/xg4AsjU3umivQviU1/3fazLGkK1ulAtP6ka2Q9igVfSWWjQf/cPXFg5qnMz76eg4UjDaaez5/Vit8zJZTPKUn1WYoRjc5p/YcA9hSoM7U935gFqstgaXQtv/4pXnPte04XVassc6PJPhOoQEHHzHvLu9rEZqxVPjSXEU5/CQu53RzlUArzFF+mKRXCScN/vcH07iIRdcfi8RRmiYCNuycjNgEsEFMorDtwBU1hNhxXKOLWEh3bOuHYZVIpcJX277rAkxlGF6dwY46t5ewqNTfzrQ9E5B07VqRJ/NvjZilL46VXrTMXkpDegr/bT8VOdPxruYkPgSIoH8Rm8PO7Iqtqebu4SggVpJcctSyeUHKrXbDJ91MaUHy+Y2YoJ7uUkYVbb1i+VjmWvtM18j73p1jMS+jeQ00CiFNC6H88pExMkU8cdmPrmpQAqMDncsoNo8UNDcYlFvkOD4yfo1Kinpmo+joYAcnQwuXQO3pMfFhKEv9tb9hm8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tis1N1hqVVAwSGZDTTJYbzNhZkVOSHpOQVpqVGswUnlWdHp1Y1pSR0lTL3BF?=
 =?utf-8?B?VUc3WWhKNnlYUnk2U0JuMnFLTURFUE44M2VkblRNa21IdmFEQU1ta0pRU3dp?=
 =?utf-8?B?dHJBaDdWWExWVnBKVEMzeC8wL0pobzRDNUUyL0JKUGtzVDVuMlc3aVg2Zmhr?=
 =?utf-8?B?Vm45cy9PNXpvZUs0eVRubTk2Smp5eTE2bnZFQkNONXVPdkFsdUtVbU9hcDly?=
 =?utf-8?B?V21tZzFhck9RanRsTmpWSnJCd20xMmQ1VmlDV0hrK0phWDljWjRneldYQkZp?=
 =?utf-8?B?Y1YyRzMwZ1VaclRIcEZFN3V5NGFIOWtjUWdZckxSc2ZvU3FmRkdPYS8wQzZ6?=
 =?utf-8?B?NUlOV2lPUklBVC80S3ZDR3c2S3VUTW52cUdYRURHNnlBa3c1T0psSEtoWXZE?=
 =?utf-8?B?WmNmZFNzNU9RbDdtUEVGWUpKY0Fsa2hYdW1kQ3UrWjdwcE4xZkEvR3FzNjNM?=
 =?utf-8?B?MGNGUFZKVlh5ZHdsWkxESi9NSytFVjV6UytCQUdqSFJFVU9ZK2pKNmYrcmhr?=
 =?utf-8?B?YkUyKzBxMnZaOGdmVEtvZ0RsRWd3VW1VcEZvS3doTEd5bW5yMmdvU3FVdmps?=
 =?utf-8?B?MjVMK3pJTDUzSURvRVBWUVMydnl1eTFKUUhtSTZVUVlFZnFxbjJOUTI1SFhK?=
 =?utf-8?B?dVk1cnR4Q05HaHNPZHpLalVaN2o1YXJIQmg5d2RWcjBvNGpsQy9hazBqWkhj?=
 =?utf-8?B?Vm9qMGllRlAwSW83eHpFVFZUSnJMWTBKbCtQZHltcmNBdDNpNE9CRzdZREFI?=
 =?utf-8?B?SHNhVVJwUXIxV29hSkxQYVVVUWlYTnhROVA3ZnRMWFJFeGlCbTZ3czhFMUsr?=
 =?utf-8?B?aDBHTlhFNk04cml3b0E3eUo3bko5aGVCRGQ0NDhjMXhUb2N0OGJQNWpCcy9y?=
 =?utf-8?B?emwxRDdJaGY1eWpOcVp2VVh6NDdiV1hMcmoxWUpSeGh1Rm9iVjdkS2lqdXRo?=
 =?utf-8?B?SmNNUHNRK293N0JEQnNxRVFoLzE2NEl4bEhzSG9LbkplTGE3czNUcVhXMVdw?=
 =?utf-8?B?OFRZZ3A0bTJrQ1hPbHlFajZYanNjTHpSdDB5SjJBR1FrZGtNaHZzV2g5Y2FP?=
 =?utf-8?B?L204QUNQaGp5NGM2cnpPY1ZhcU15ZXlsMk1VL0h0TmMxdzg5YXNycVpvNWov?=
 =?utf-8?B?cHlOb055Z3JOd1BTcFdJSDFMeE5hbkFGM0FnbDVueTdmQmNHZi9Cam5ORnBS?=
 =?utf-8?B?bnE4VHcwTm9IQ21GWWo4VUZnejF4T0FTR3JrblY3MjdzbEtCZWR5U1A5UDNT?=
 =?utf-8?B?eDNyOGVhc2pndU13NTNxVkRva0JEZ3dNMGl4VFk3V1V2YytiTE80M1VncnZv?=
 =?utf-8?B?R0FXTGg2eFNyWWZwZk04VWNrQXVqNFlYMmNmQnJ5RllJb3JNc0l1RktEZEZt?=
 =?utf-8?B?SlcxS0IxL1hJalA2cWpDeGk2elIxY3JwSUhhS04vSkFscTdFcnJUZTlCRWFx?=
 =?utf-8?B?OTl6MUg1TTBUNGEyZ1hWdEZIbldabEs1MUd0U0hyTGVMWlZ2a2VqZW9OSGxh?=
 =?utf-8?B?M1QwZFpaY0hLTU5WakVJQ3VvVzY1MG5GVGxOQ0pib3I4TnlaR1lDRUxReTdm?=
 =?utf-8?B?R0liSWRIcmVQKzlLQzN6ay9CYktWb0dNUG5sM1lDWTF0UFRHZzluWGpudzBi?=
 =?utf-8?B?SVE1ekkwOUxPeUdxQXFRM3VOSXRlemV6NVBVcTllWXpmQzFsTVVFb25NWUd6?=
 =?utf-8?B?TDd3ckpxMlhKVWhWSVhUcEJ5akMrV3grQmtlcllnbmZwRlVFV2Y0aS9vOFU5?=
 =?utf-8?B?STFhWWV4a0JwUUUvRGNnc2FTc2NCbU04dVJhNFFVWCtPZ3IxTzhrSWlUelJi?=
 =?utf-8?B?RUFDS01tNjRjSERWOUtyQlNGeklaRXArNGtiRUI5emM0WjBJN240dkhQT3Y4?=
 =?utf-8?B?TTZ6ZVljT0RTUk93Mm1lQ05nRFBIYXFteUpOQjN3UEhxTTJmdVlLRXZLK28z?=
 =?utf-8?B?L0V5eVJmazVzSk00dzJURTdFcmNQT2g2VGRQUTNjdUkyRXo0aW9zbXhjK3g4?=
 =?utf-8?B?cFlGZGVuL3pEb1pwZGh0ZVJxSllKOTdwTkZ3RUJud2RnTWE5bFdwSisxMGMr?=
 =?utf-8?B?UTk4Sjh6djhBdEFkNUNKRzVmYU1GMmhkR2tJU3hlTEJFN2x2YWQ1SU9zbGE2?=
 =?utf-8?B?SUN1OE12YkhXMFZlQkpndzdLZTErUXZ5bjdscTFhNTcrV2FNUHZ3MTlBYU1W?=
 =?utf-8?B?djgzYVJiVXFJem1WVVVKQTB5N1V1bzJwNi9nVmZqaHZCVjZFT0pnNlFORkZx?=
 =?utf-8?B?c2dIWTdINElOaEZrWEdydDFsNVFWR2N6Y2J4TjN6ODVxbnNqOU5mUmxRYzJP?=
 =?utf-8?B?UTN3RGJFN0tId3pxKy96UVVHY1kwNFd1My84T2duT1YwaUo3K1VUbXA5S0xZ?=
 =?utf-8?Q?lmJ6XCuLwLO2tpYI=3D?=
X-Exchange-RoutingPolicyChecked: hCbe38UToCBMuBff6jZcHiiB5MUga585gR3Ca2DXFarNoJODuBKNhupnVZAT36mLEfbyTGFoxnMTdMjOyBKw8OyeniLv4TA/OCJERXs3S6jP2UkCu0NjwnNDLqJq0q62L84cw1UVBHAG9DgDdp/JlOPar3dzMgnZXmqjh21eE1xfeWkenEm7eSuS16gRZ6YHmK75bxqPK038XeQE6G3NY6/xzNn5A625t0uzI+SOiaBUr1PBfRJze2oQ5wclv5afj6hE7e/zr44NFbYxb61V9XitPkA57QLjmiLHRd6I1GlbhaqOqX/wfBFYe/xfF4EIUn52Vn2Htr8+d4PkZjLB2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 058465d3-091c-450b-9f70-08df5c62b86a
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:25:18.1724 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aArDby+PSwkMloQ8Xn47Y672j4iEmg2GdirwkFAu8WWUkNl8l3L5fEHepI6XW4JyNDv+YYHhbZIDpe7gwUTaS9rA79Q5U4cb7J/M2kYxYFA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7475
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 2:58 PM, Vadim Fedorenko wrote:
>>>> We really should delay ptp_clock_register until everything is
>>>> initialized. I'll see how hard that is to fixup.
>>>
>>> Ok, as you are already thinking of how to rewrite this part, could you
>>> please move periodic work into ptp_clock_info->do_aux_work. That should
>>> simplify worker management and make infrastructure work easier as there
>>> will be common name for the ptp worker process
>>
>> The reason periodic work today isn't part of PTP is because the work
>> task was previously required to execute on each PF, since each PF needed
>> a cached copy. After patch 4 of this series, thats no longer true.
>>
>> I was hoping to get a chance to send some of this series (well, a
>> version of this patch and the semaphore lock change) in this window
>> assuming Tony gets some space before things close. At this rate it looks
>> like timecounter as a whole must be delayed.
>>
>> I can include a change to switch to the auxiliary work thread after the
>> timecounter changeover, would that be acceptable?
> 
> We are waiting for other patches to get to upstream. And they are
> blocked on this change. We can make aux work thread change as a part of
> next work.

I'm not sure I follow what you mean here. Could you clarify? Do you mean
that you're waiting on other patches that are dependent on this series
(timecounter work?) or dependent on switching the aux work thread?

Do you want me to include the aux work thread refactor in the same
series as the timecounter work or hold it until after as a separate
work? I'm ok with either since it seems likely that there won't be space
to submit anything else for next this cycle. There are only a couple
days left and the Intel queue is still blocked by XLVF. Due to that, its
likely timecounter work be delayed until the beginning of the next cycle
in early 2027. As I explained earlier I can't do it "first" because
currently each PF does work that we need to merge with the cleanup of
the cached time value.

I'm drafting a version of the aux work change which I plan to include in
v7 of my timecounter proposal.

Thanks,
Jake
