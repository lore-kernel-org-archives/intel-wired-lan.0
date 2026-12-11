Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1A8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 21:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kPX7C/si;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iu0OwlE4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75B4B4057C;
	Fri, 11 Dec 2026 21:43:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xDLYyk5x6Xln; Fri, 11 Dec 2026 21:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BACB4066A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025429;
	b=cLrWKnvMs1CbQEIqbzJmDb3GyimKhpOEowxcfgi7ZtlERkEL6kjycGOG+3afihV72U+X
	 e85W/nPQgc086v1DrpBk6MfBKR0r2LZdTJarSP6juTP2ZtNyLEryvhkCa/IGEnga8XGcW
	 6e8Thgg8ZQMRocOKfF5I/SEhSO9dC20ASmDixXN8mhKGSyD41pI/oafAWWoXh8TMns8dX
	 ywlQcv9aRC027t5r0vMd8scqBeyRmuVi4mUSvjeFta1DzdatykgvASgekiWZzMTF7LxpZ
	 d6UZUOEajbRiq8mXey5s5CrPsnSp/x5OrgappCiDoFXbKFEdwD/9MNST4Q0SFzlRX2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025429;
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
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=3f2vJTo2q3gwJJKylmfeqvIucw7UB3u2OKMW4B5xtds=;
	b=Rj3JijUeCSDYeJkFpsadRtfp+UrliFKbGL3cAya1tsEkz6K0lTqfyNV+FYFwgRt32Afu
	 sUYxdi9ddk6ek6qa2O/x2LMa/UZifUViOF0NuzQ+5XPNpGZ38+W4jP9rAGkBbTz5QEyrP
	 RvKqX/RZ+VjP3+2TvubW5+571hl/IRQWWHUcRpBqdw/MtPbnQvw5mR+0U0kgLFI0vQ52S
	 r/wyKX6Eir8MgNFBLEN2W+S/BcqPsp9nDDhoWRylsexacOQ/o9t9o9kxfSyy4XSWkjNz+
	 RbEtFA0bwzOFN/KVLcgeF7/Qp4C/sHvdNdsv3Xdib73RPLtADic+zZgVcIVuKWBkq5g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iu0OwlE4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797025429;
	bh=3f2vJTo2q3gwJJKylmfeqvIucw7UB3u2OKMW4B5xtds=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kPX7C/sic+e+KYrgLdP8x9CCy/qCCk7ydyvJIhlvwYJC6cwrDocuU6g4we5TsgKvW
	 Dccq6WIUcbt38yvdPigWRBXqmnaDilUtyi1Az75ij60Gn4iKviphPV5Bc/KG28JLo8
	 hq+859iouI7Q7lPm6AMX5JdrsRDJLIFlEAvvGNqEVXH+hlEXdcsY/7n+wolAnhcFwn
	 x0qaTOjS0LKRKZDpCpJOYDQBcxVMBfPQ4UNLHw2+wI+MD2/5NSp3+04JRUsyeAXHD9
	 P2aVMTiRaCsJkwqL7cFCOM0Va6uG5xlGOh/WXyM0O4enh5HrEpc/t217Tk62hm6E3r
	 GM9wBLzg6V3Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BACB4066A;
	Fri, 11 Dec 2026 21:43:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E61C8111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:43:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A031F4066A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DlfOURHixfth for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 21:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35C1D40649
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.9;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=iu0OwlE4
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 35C1D40649
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025419; x=1828561419;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3f2vJTo2q3gwJJKylmfeqvIucw7UB3u2OKMW4B5xtds=;
 b=iu0OwlE4ayn2Imh1t9CrVXm5Pxwt0O5/8D9EI/dQGDxYMb0HH8bkQTM8
 bKw9o9peOFaEzztD8W47gNafhz5HKgChhgW2L1e8/rFFSQWr795j2tKbV
 Umyh55qCw8yqZlYKYiULdIfqPxzL+W+zW6qLs31jK8Wxq+0rb8k70dQS9
 x0Ggcmqw8spKPBKajvAglU2XYwo2UnlT8gIWYbD5QEYS4M+vzKfKsNCou
 QrusbXBUxFasSGguq9qcx8JRyuS02U4WvmgmGJKknmI5ducavHyen35pL
 imKkGQ4J6/adpxCmNZbSgpyTOqwQd4thKJRGnYR2zA9qK48o7roZbQ+hm A==;
X-CSE-ConnectionGUID: FJHeEtTjS+GFnNF+jP7PXg==
X-CSE-MsgGUID: k3xFcl9gTJm9zQyLflmQLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5979267"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5979267"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:43:37 -0800
X-CSE-ConnectionGUID: KluqfAFqSliigj3kE57eGQ==
X-CSE-MsgGUID: 1OsqrLowQ+alVVvX4lndSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15981348"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:43:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:43:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:43:36 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:43:36 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by CY5PR11MB6536.namprd11.prod.outlook.com (2603:10b6:930:40::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 21:43:32 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:43:32 +0000
Message-ID: <60634b31-e12c-491f-8707-eba30c27e075@intel.com>
Date: Fri, 11 Dec 2026 13:43:28 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 3/4] ice: resync uplink filters after a switchdev
 session
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
 <jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
 <sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-4-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261202071642.2527605-4-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0037.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::10) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|CY5PR11MB6536:EE_
X-MS-Office365-Filtering-Correlation-Id: e24bdf2d-7dcb-4e9d-991c-08df57cfcd19
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|366016|23010399003|5023799004|4143699003|56012099006|18002099003|11063799006|6133799003|22082099003|260925021311599003|261022105027099003|261021135927099003|260925022911599003|260925021911599003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: SIb90EJst/4K10NHiY3E8l7x+dzIgEtBlKawdKQGSe+wrdE4rydOEmw5p/ehDMSVMb8yQaQ90sVK719yQx2LkNWVdiGgRkSzUrrEHA9HgdLvW2dXGatkWWRZ/ULivzhJVmTNWNrDxFMPY08OFEd0qRqL3XOoNj/eYiI4rcHeGDtucN8xcdVP4oT3r6Jwlebn8n0+c/1hpxq/P/p5zad4exc5hNUDs76ppVEM8UJ3w436Lge2TGddBsRhBMu3x0T280ZY20egeGJZvbOT0PhbVmZVgGjeutESY6TmYXhsj8boyT55MFx5872RzIatxDk8sodLwENgb6hctz3SYFdB1URDDrKtN+f2bmy8BPYonpyurxqkThhgw3ERlxVCcCE0DfDzYq6f3w+N2RLtfDKNNAq0fQTLR6v5jJ5RJgspcNpodlTPvJmshg5VLfmmZ7EHseKjhklSO4DkRWyhFRtLybMPE5d4GBH5wMIBBgsYM5C/rpYgx+nKs8cFFdExJ/w3ocjjv36yCN9kYBQhnEyPh1Ht4Vzgqi4f4ZWhPp+3YU7Fuw4k4Ppmkr3nd0Ageqh/DUjl/5OQFP2Z8P1qmZunIuspMdGvSl/KJM1uLl35KryIeYl8ExwPZH5efl8c8W6+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR11MB8462.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(5023799004)(4143699003)(56012099006)(18002099003)(11063799006)(6133799003)(22082099003)(260925021311599003)(261022105027099003)(261021135927099003)(260925022911599003)(260925021911599003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmcwMXUxUHRFT0pERnJzbDBvMnAvV0dKVVhmbGpJSkNHSnA5dkNPRVNMSjFZ?=
 =?utf-8?B?NXZPeStwY2s4STVJK0RRbUk0U3VzZ1NqUnpPcFB0STR5anhxdkxaTDBiVWg4?=
 =?utf-8?B?Z1ZtNm9GQ1FjWVc0RnU1Uy9QS250K0paMC8vOVZYMDBBbXlkYVpCb0RRd25w?=
 =?utf-8?B?eUpoMm1hUVFOSHRtN0tBdEdJeDB6eWh4bWlIRU10aVRyVWlmdVkvbnROL3pP?=
 =?utf-8?B?WUt2ZGQxajk2VlQ4NFhNWk1SYWRiaTR6aHlkcUl6enhhbG4yUVJCUkpiRWZz?=
 =?utf-8?B?aUNtUmtUcFNSaHBENVRLM2pnSG9xVFlnNmFkUzYvVUZXU2swS2hleUFiRWMx?=
 =?utf-8?B?VU9IUjNpUjNJc1M3UW9PUlpnWjQ0ZzlXci95WWhmaktPV0dVTzR6WE9VV2Mx?=
 =?utf-8?B?RmE0TDZaY01UZWIrMWV3RXE4bVJIcjRiVU03WXpjL25naFBlQzhJaDB0WDFS?=
 =?utf-8?B?K1RPTzF0WjE2YjNkQnZnS2Myc1A0L1BINnN0MGZlT1Z5bFFIci83amhCUUo1?=
 =?utf-8?B?ZU03R056bDRpOVBKTFNtNGl2YWl4NE01b0JmeDBDTURyWW9xSktaanY1UUJj?=
 =?utf-8?B?TUJQaU1mTTR6c1FLdVRlbnUrTGZQNUpnS0JuZWtVN1hjWlVCQnVacUxjanRO?=
 =?utf-8?B?VkZQOHFRTno3OEY4bDdUQTkxTEhicGIwZHloYXh5WlV0UkNjc0g3ZmtQa0pi?=
 =?utf-8?B?NWpoRjhJK3NmYU40bXNTcjNTcVk0M3RteGtZRFhkY1NGTzBYWnZldWtTSmlP?=
 =?utf-8?B?VlZWN2labWU1WHdhem9wbmdXaGNPYTZ2dVhBSmt2TGFPTkc5MnFmcGgxVVpG?=
 =?utf-8?B?VEZFL2RzOHRMQjVmQ3lueS9GS3grOENzTDUwd1Q1Yis2SVErWC9NYWRMZWRy?=
 =?utf-8?B?L2VsV1lHY1daM1FXbTN3cVZtV05tWVNOemEyT2JBVW4vZWNqeVBaRFd0aHd6?=
 =?utf-8?B?bkI4Z3JZVUp4UTJQVnhMQlVVL2J0N0FmUTIvYTlZNmZHaUtkRitXL055bkdJ?=
 =?utf-8?B?TlZEdmJjRWl1K0Rtc0gzL1R2bUpndlZBRTc0a0o0Si9yQWl5Zm5UemI2aVd1?=
 =?utf-8?B?RWxEdUFRNGNvSTU5bWdLdXlubnRYNjZtdnQ2NHV1K1E2T0kyMU4vVGQxL016?=
 =?utf-8?B?YWY1bENhSG5qam43RmFLbkpUTE9MMUx2TzVKdkpZSDVGYkdBN0VvbkY0aTBP?=
 =?utf-8?B?SVpkMnhmZjJVdXhrK0ZMMGpoKzNGbVlYQzgwRkF6ckp3TzFoSWZuV21HNlZv?=
 =?utf-8?B?KzlpcUx3WENsaklFUisyMjFFbHM4emc1MVFnYmJiRW9xcStCYnNKU2htYjJo?=
 =?utf-8?B?NElVUk8rSWl3YmpGZko1N1RDUVU4UURMSXp1SW4vYjN0S053K1Bmd0JmcXgv?=
 =?utf-8?B?VzgxMWh4TDR3bEs4Rm9PVXpFM0RzL2pQRkZ2VGpWQitySzBUUFgwZDRPRGJE?=
 =?utf-8?B?dlZqQVh5SkRSSEg5Y2x6cEJlZGdCZm1ySnJHMmdTTDVUV1RvNUZQSkN4RE5j?=
 =?utf-8?B?d0VmU096cFUxUkltM3lEWXRGSE1lY0VvNVZSeElVcy80RHl4SFJxT3puV210?=
 =?utf-8?B?YlByOEMxM1R5Z0FYb2JzK0VVZEdOY0xZNjUzM3NWNmRIOC8ycEM4Q3ZydTMw?=
 =?utf-8?B?K1BmVGEwQ1B1TURuRW9BcG9RcklrdisxSmwxMVlVQmkxV0lJRVI3VnUzR3RR?=
 =?utf-8?B?V1prVjV6aDFhdDNRQzVMSTZtZzl5NjlhRVltVFVYalJxY3JsbklwOHc0NnlN?=
 =?utf-8?B?ZXRtakY2bzJBVndxcU9zaENXKzZoSTR2M1dZOXhzV1Y3T2dOK2pIWUhNUVZh?=
 =?utf-8?B?U1hxcys0bWx1YVowbS9pMGIvUXh3eENERWRyL09kYnNoRzlYY1VXblAwZjBz?=
 =?utf-8?B?VHY1bS9CTkRSWms1R29zKytKN0VFOWpYQlJ1ZEc3Z1R5NEJhV05zQ05yRll3?=
 =?utf-8?B?NUlhNXpodGVFcDFjSUt2eEpOZW5odUFRYnE3WGxDNjlXWnUxYUQ2WUw3b2J5?=
 =?utf-8?B?LzR1SS90L0VTSE9LbmcxdVlMZ1BjZEgxT0phRUVZeFRQSkFqcmQzVVl6K2Fj?=
 =?utf-8?B?QW9NaEs2NkFGTERSbGNEYm91N1MrSEF3ekRXZlFsMTVRNUtSQnJWUW1mWURO?=
 =?utf-8?B?Q1lOZFVRZm94KzE3SUdkTXlBWmZLeDdId1ZJd1JDWXYxOU0ra3dISll0M0hY?=
 =?utf-8?B?OGZoYW1qTGh0bHI1MS9xVTA5clRMZXYxZTk3Y2Jac2tzS2Y4RmZwLy9hTzNN?=
 =?utf-8?B?SVF0U0pEcXFLM1hWenNIeFV6OXJkZ3NMNm5lamxMMjBiTUVzMCtXeGFlcmFo?=
 =?utf-8?B?ZlYyR1lMemwxZ3BQTUR0OFpEWW5QaHlNZE12eFdSTldvVmk0c09SZ2x5Q0c2?=
 =?utf-8?Q?llxG43ujjVz6ZNfg=3D?=
X-Exchange-RoutingPolicyChecked: PDdTjNzI263IdTHVwO8RZu63gLjMYCyufVBodpg4Bxxn8Gx0Ev17QDqsH9uYznS2IR9fl8NoLD87wxGAN42S0bfIxG7FCLs11sHrT18i/xH6qhlASYXVUlUzDwt66ZFtf7j9GjjcRReOeuZ37NhxaKDlhJ8IxPBDAGQf7a4yDrUqcoLR2sqI1bsbdHUhauQp7an61mtl7XzrD+OOPxrBUmQnnER/9RFEcZs5b/kpqRIWM4EHK8j/eJW756uIEMgQb5ppEuwwIUIBZ4RGoV2eZuT2a3HfVMdQ+Abu2weXmidyfQDZ09Hdr+9jZEDvqKNvClXu9PBKZhPtq7HQdnzEwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e24bdf2d-7dcb-4e9d-991c-08df57cfcd19
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:43:32.2879 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xOqtmD4qlt7jWl3CCGHDZpEgJe/hZOSMiZMoXn+RhAc3CKzzZ/FwqMgBbq6YhtlzcMm/9B6L4GFKYH/YZKQc1dX8U1Qt/hxEFwJ5bMqRhus=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6536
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 11:16 PM, Petr Oros wrote:
> A switchdev session leaves the uplink filters out of sync with its
> netdev. ice_eswitch_setup_env() removes the multicast promisc rules, and
> ice_eswitch_release_env() removes the default VSI (DFLT) Rx rule that a
> promiscuous uplink needs. ice_set_rx_mode() ignores the uplink during
> the session and nothing syncs it when the session ends, so these rules
> are not installed again, and flag changes made meanwhile are lost.
> 
> Let the eswitch own the uplink promisc configuration during a session.
> While the new ICE_VSI_ESWITCH_UPLINK bit is set, ice_vsi_sync_fltr()
> leaves the promisc configuration of the uplink alone. Its address list
> filters are still installed again during a session that starts with
> the uplink up, an older behavior this patch does not change. When the
> session ends, after is_running is cleared, ice_eswitch_resync_uplink()
> clears the bit and queues a full filter sync, which programs the uplink
> from the netdev flags. As before this patch, nothing retries a failed
> promisc step on its own. A full barrier in ice_set_rx_mode() orders the
> flag change of its caller before the is_running test, so a change made
> while the session ends is not lost. The is_running accesses use
> READ_ONCE() and WRITE_ONCE(), they are read locklessly in the Tx path.
> ice_vsi_sync_fltr() releases ICE_CFG_BUSY with clear_bit_unlock() now,
> like the new sections, so the stores it makes in its section are
> ordered before the next one takes the bit.
> ice_eswitch_setup_env() drops a filter sync that is still pending, so a
> session that a reset creates again does not run the sync queued when
> the old one ended. Also subscribe a promiscuous VSI to multicast when it
> already holds the DFLT rule, and enable VLAN pruning on every promisc
> off, because it can be off without our DFLT rule after a session or
> with LAG.
> 
> When the driver is removed during a session, the session ends in
> ice_remove(), and the sync queued there needs "ice: stop the service
> task before the PF is unloaded".
> 
> This does not restore the uplink VLAN filters that
> ice_eswitch_setup_env() removes, a separate problem that now also shows
> when promisc is cleared after a promiscuous session. It does not change
> the unicast filter that ice_eswitch_release_env() adds back either,
> which is for the permanent MAC address even if the PF uses another one.
> 
> Found by AI code review, starting with the Sashiko review of v4, and
> reproduced on an E810-C (FW 8.1.1, ICE COMMS package 1.3.55.0) without
> kernel changes:
> 
>   ip link set $PF promisc on
>   devlink dev eswitch set pci/$BDF mode switchdev
>   echo 1 > /sys/class/net/$PF/device/sriov_numvfs
>   echo 0 > /sys/class/net/$PF/device/sriov_numvfs
> 
> after which unknown unicast no longer reaches the PF, and with this
> patch it does again. Also tested on that E810-C with promisc changed
> before, during and after sessions, allmulti across a session, and PF
> resets and driver removal during sessions. LAG and switchdev setup
> errors were not tested. No kernel selftests cover this.
> 
> Fixes: 1a1c40df2e80 ("ice: set and release switchdev environment")
> Fixes: 2571a3fa6251 ("ice: Prohibit rx mode change in switchdev mode")
> Fixes: 5c07be96d8b3 ("ice: Avoid setting default Rx VSI twice in switchdev setup")
> Fixes: 776fe19953b0 ("ice: block default rule setting on LAG interface")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - The is_running accesses use READ_ONCE() and WRITE_ONCE(), and
>   ice_vsi_sync_fltr() releases ICE_CFG_BUSY with clear_bit_unlock(),
>   like the new sections.
> 
> v6:
> - ice_eswitch_setup_env() drops a pending filter sync, so a session that
>   a reset creates again does not run the sync queued at the end of the
>   old one.
> - Full barrier in ice_set_rx_mode() before the is_running test.
> - The message no longer counts the address filters among what a session
>   leaves uninstalled, it says that the address list filters of a session
>   that starts with the uplink up are still installed again and that
>   nothing retries a failed promisc step on its own, and it names the
>   dependency on patch 1 and the permanent MAC address filter.
> - Dropped Ivan's Reviewed-by because of the code changes.
> All after the Sashiko reviews of v5.
> 
> v6: https://lore.kernel.org/all/20261130132107.1177185-4-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261127085714.1207361-4-poros@redhat.com/
> v4: https://lore.kernel.org/all/20260708125755.706263-3-poros@redhat.com/
> v3: https://lore.kernel.org/all/20260701133601.2118382-3-poros@redhat.com/
> v2: https://lore.kernel.org/all/20260622113428.2565255-3-poros@redhat.com/
> v1: https://lore.kernel.org/all/deef5756e534ef06c12d910c5305d3fd205d30a0.1781786935.git.poros@redhat.com/
> ---

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>

>  drivers/net/ethernet/intel/ice/ice.h         |  3 +-
>  drivers/net/ethernet/intel/ice/ice_eswitch.c | 49 +++++++++++++++++++-
>  drivers/net/ethernet/intel/ice/ice_main.c    | 28 +++++++++--
>  3 files changed, 72 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
> index 432da05c48c08a..39e261f216b561 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -321,6 +321,7 @@ enum ice_vsi_state {
>  	ICE_VSI_MMAC_FLTR_CHANGED,
>  	ICE_VSI_PROMISC_CHANGED,
>  	ICE_VSI_REBUILD_PENDING,
> +	ICE_VSI_ESWITCH_UPLINK,		/* eswitch owns the promisc config */
>  	ICE_VSI_STATE_NBITS		/* must be last */
>  };
>  
> @@ -931,7 +932,7 @@ static inline struct ice_vsi *ice_find_vsi(struct ice_pf *pf, u16 vsi_num)
>   */
>  static inline bool ice_is_switchdev_running(struct ice_pf *pf)
>  {
> -	return pf->eswitch.is_running;
> +	return READ_ONCE(pf->eswitch.is_running);
>  }
>  
>  #define ICE_FD_STAT_CTR_BLOCK_COUNT	256
> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> index 44ef1fcfc6e4a5..e91f126bc8a67d 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> @@ -10,6 +10,34 @@
>  #include "devlink/devlink.h"
>  #include "ice_tc_lib.h"
>  
> +/**
> + * ice_eswitch_resync_uplink - hand the uplink filters back after switchdev
> + * @uplink_vsi: the uplink VSI
> + */
> +static void ice_eswitch_resync_uplink(struct ice_vsi *uplink_vsi)
> +{
> +	struct ice_pf *pf = uplink_vsi->back;
> +
> +	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
> +		usleep_range(1000, 2000);
> +
> +	/* VLAN changes during the session may have added these */
> +	ice_fltr_clear_vlan_vsi_promisc(&pf->hw, uplink_vsi,
> +					ICE_MCAST_VLAN_PROMISC_BITS);
> +	ice_fltr_clear_vsi_promisc(&pf->hw, uplink_vsi->idx,
> +				   ICE_MCAST_PROMISC_BITS, 0);
> +	uplink_vsi->current_netdev_flags &= ~IFF_ALLMULTI;
> +
> +	clear_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
> +	set_bit(ICE_VSI_PROMISC_CHANGED, uplink_vsi->state);
> +	set_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
> +	set_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
> +
> +	set_bit(ICE_FLAG_FLTR_SYNC, pf->flags);
> +	ice_service_task_schedule(pf);
> +}
> +
>  /**
>   * ice_eswitch_setup_env - configure eswitch HW filters
>   * @pf: pointer to PF struct
> @@ -28,6 +56,15 @@ static int ice_eswitch_setup_env(struct ice_pf *pf)
>  		if (ice_down(uplink_vsi))
>  			return -ENODEV;
>  
> +	/* the eswitch owns the uplink promisc config until the resync */
> +	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
> +		usleep_range(1000, 2000);
> +	set_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
> +	/* drop a pending sync, the address lists are unsynced below */
> +	clear_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
> +
>  	ice_remove_vsi_fltr(&pf->hw, uplink_vsi->idx);
>  	ice_vsi_cfg_sw_lldp(uplink_vsi, true, false);
>  
> @@ -77,6 +114,8 @@ static int ice_eswitch_setup_env(struct ice_pf *pf)
>  	if (if_running)
>  		ice_up(uplink_vsi);
>  
> +	ice_eswitch_resync_uplink(uplink_vsi);
> +
>  	return -ENODEV;
>  }
>  
> @@ -312,12 +351,13 @@ static int ice_eswitch_enable_switchdev(struct ice_pf *pf)
>  
>  	netif_keep_dst(uplink_vsi->netdev);
>  
> -	pf->eswitch.is_running = true;
> +	WRITE_ONCE(pf->eswitch.is_running, true);
>  
>  	return 0;
>  
>  err_br_offloads:
>  	ice_eswitch_release_env(pf);
> +	ice_eswitch_resync_uplink(uplink_vsi);
>  	return -ENODEV;
>  }
>  
> @@ -330,7 +370,12 @@ static void ice_eswitch_disable_switchdev(struct ice_pf *pf)
>  	ice_eswitch_br_offloads_deinit(pf);
>  	ice_eswitch_release_env(pf);
>  
> -	pf->eswitch.is_running = false;
> +	WRITE_ONCE(pf->eswitch.is_running, false);
> +
> +	/* after is_running is cleared, so no rx mode change is lost, its
> +	 * test_and_set_bit() pairs with smp_mb() in ice_set_rx_mode()
> +	 */
> +	ice_eswitch_resync_uplink(pf->eswitch.uplink_vsi);
>  }
>  
>  /**
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index b05eda1bf50ae7..3230ee88fafcba 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -394,6 +394,10 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  		}
>  	}
>  	err = 0;
> +	/* the eswitch owns the uplink promisc config during a session */
> +	if (test_bit(ICE_VSI_ESWITCH_UPLINK, vsi->state))
> +		goto exit;
> +
>  	/* check for changes in promiscuous modes */
>  	if (changed_flags & IFF_ALLMULTI) {
>  		if (vsi->current_netdev_flags & IFF_ALLMULTI) {
> @@ -438,6 +442,12 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  						      ICE_MCAST_PROMISC_BITS);
>  				if (err)
>  					goto out_promisc;
> +			} else if (ice_is_vsi_dflt_vsi(vsi)) {
> +				/* still the default VSI, so subscribe it */
> +				err = ice_set_promisc(vsi,
> +						      ICE_MCAST_PROMISC_BITS);
> +				if (err)
> +					goto out_promisc;
>  			}
>  		} else {
>  			/* Clear Rx filter to remove traffic from wire */
> @@ -450,11 +460,12 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  						IFF_PROMISC;
>  					goto out_promisc;
>  				}
> -				if (vsi->netdev->features &
> -				    NETIF_F_HW_VLAN_CTAG_FILTER)
> -					vlan_ops->ena_rx_filtering(vsi);
>  			}
>  
> +			/* pruning can be off even without our DFLT rule */
> +			if (vsi->netdev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +				vlan_ops->ena_rx_filtering(vsi);
> +
>  			/* disable allmulti here, but only if allmulti is not
>  			 * still enabled for the netdev
>  			 */
> @@ -478,7 +489,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  	set_bit(ICE_VSI_UMAC_FLTR_CHANGED, vsi->state);
>  	set_bit(ICE_VSI_MMAC_FLTR_CHANGED, vsi->state);
>  exit:
> -	clear_bit(ICE_CFG_BUSY, vsi->state);
> +	clear_bit_unlock(ICE_CFG_BUSY, vsi->state);
>  	return err;
>  }
>  
> @@ -6054,7 +6065,14 @@ static void ice_set_rx_mode(struct net_device *netdev)
>  	struct ice_netdev_priv *np = netdev_priv(netdev);
>  	struct ice_vsi *vsi = np->vsi;
>  
> -	if (!vsi || ice_is_switchdev_running(vsi->back))
> +	if (!vsi)
> +		return;
> +
> +	/* order the flag change of the caller before the is_running test,
> +	 * pairs with test_and_set_bit() in ice_eswitch_resync_uplink()
> +	 */
> +	smp_mb();
> +	if (ice_is_switchdev_running(vsi->back))
>  		return;
>  
>  	/* Set the flags to synchronize filters

