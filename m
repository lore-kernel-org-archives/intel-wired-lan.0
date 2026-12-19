Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A683606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 08:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BkgCwY1p;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vpe0Iafd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36CB7822D6;
	Sat, 19 Dec 2026 08:35:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJo-2R5LyNp5; Sat, 19 Dec 2026 08:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37B7C822E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797669329;
	b=NegnxiwUdw2mOeXmh9/a5SZZD7NhVhOfLL3YKw98tgPD/OjAB6QC87I3dMSTICpxEsFh
	 Gi1gB1ZrPBjLPc8zEPfRCrgvqWVJfodBkryHTwAppo/IAfONarrBylP21LvlaNSI3WLY4
	 9fXROqpRvEy2QjL4sZ3WnS6yFsoG/umbbluP79RNE6/rVWWWXJoFMHK59coHnj9QMEJWD
	 3hdCuikMASZM30d57w1yuIFN7Nf/a6bsfW9l7AEHAE1cosKVZrZOC0WIARjeOkY503G/Q
	 pyqm1xdmXsKq2VIb8YGxjiXMikL4lgGh8e5yRHujdOq1AS+Jg38KWd0OMXBfjNqG/LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797669329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tyeRjuJi8CuWXzzc01SyE0kdP0BqhreHPUcmdYb5FUQ=;
	b=X/Zj5ZKCj7XCiR3lD8Fi2ICR1bOpGD3+ybRJ5N6hAnXr+rVBxw8rlnyndpWXNAjxioC+
	 e/nzonmjylNxkUzhoS45BYErpmccvVq22DPpB1tkEswJZQzMxsx0IyE+zf8QGrmq+QHFT
	 YGaqoQH7GcJ8MoBQ4J1MBmu0NvMR7BtrT1zkaH7Ul/ITu0M+uYecrEgYXCs/PunR8aIfh
	 Ezj7sHEIfIV5Pnx+VP9OuZ3+9EathYdBBm48n5tiEh4L0WF+TzvJSBGT5ZXx6crWI/8q4
	 gdSBMQeGad3GKRaU06IdMy+jf/ALaAzF5f4chx/1lYGWHMT87Zaok/X49p3MqhB+9Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797669329;
	bh=tyeRjuJi8CuWXzzc01SyE0kdP0BqhreHPUcmdYb5FUQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BkgCwY1p0EEXIbFUJ4i7oyBXJ7EulRucnv0shw6Sysn8ZQ2mMXk+RZ86qEExkWjOe
	 a/0AwjKGPGiT8TIY397B3WzoCkyaDQBu5B2PYzrzW9Z+Y5F9tWLdmLWiXgMWXIOKw7
	 f0rVGqqyJNpIfLDdDDXx4dUNgzLuQ+jG9J0XJg/nH16vnGFgo5qwargUZui6aaOJfU
	 LgzY6ld1rnbgzqfQLIJ+Zktv+zcSIPeZe0XNNqUljY92XUA7EzvSUt356zw+VU7wUi
	 FVJb5fELtQrMas0fpIo7d0s/zs1BVQCfEzYWEaxBlcNYGJSQkE0BilqkjTJOvqfpcz
	 t/UYrvcPS31/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37B7C822E2;
	Sat, 19 Dec 2026 08:35:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EF6C9DF
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:35:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 549BD410AB
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3liEIjQHC1Q8 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 08:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA0CA410A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.4
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Vpe0Iafd
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EA0CA410A5
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797669326; x=1829205326;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=3lrJlE6ASYxnxrvDZdo2nYGqDZqvU7JeCVPGG98+5Ig=;
 b=Vpe0Iafdv7YOzz1pZdnvGzeZgsb4ZYe8XaBfjHcG0FgVVdQKGjX1drkr
 C7/fOkBC/MZrPKS0S8Ztf43MqC+tYY3YWfNqacYpdiGs0WeJ0h9ogc5Ek
 ZCFt0PpWbgfl/bHk0FmBNQ1j65yiHFPmktlvhnmp8Rs8lq/dR63i1AZMI
 2zNZinP0Xu/7VjAE3ysEL+msfaSyf8U6viPK0uocBUo5mf03ZPG8+40C5
 XD3O4PMuMJJib6Rt6t7PEo7NbvEw87bGqwyrgNLeR9lYdo/RGtjkwRjvq
 7yIf53KKos6zzsF4ar5EHvrbwxvl20MLJBZD++3hsuHkNo3ikV/tIIFkA w==;
X-CSE-ConnectionGUID: SWHK8geaQlGEHP3uzGjSAg==
X-CSE-MsgGUID: CYtpJsmbQGOQVSNN3O35Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1584945"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="1584945"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 00:35:25 -0800
X-CSE-ConnectionGUID: CrLFeVv7TQWThIiX4MUJjQ==
X-CSE-MsgGUID: AMPjAaUNR8qlg/v6kjN+CQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; d="scan'208";a="18129325"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by orviesa006.jf.intel.com with ESMTP; 19 Dec 2026 00:35:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xepuR-000000004u9-170S;
 Sat, 19 Dec 2026 08:35:19 +0000
Date: Sat, 19 Dec 2026 09:34:29 +0100
From: kernel test robot <lkp@intel.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Jakub Kicinski <kuba@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Jiri Pirko <jiri@resnulli.us>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: Re: [PATCH net-next v2] ice: make devlink param to configure misc ITR
Message-ID: <20261219092807.6KZxAwhZ-lkp@intel.com>
References: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vadim,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Vadim-Fedorenko/ice-make-devlink-param-to-configure-misc-ITR/20261218-144846
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261218144846.3040308-1-vadim.fedorenko%40linux.dev
patch subject: [PATCH net-next v2] ice: make devlink param to configure misc ITR
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261219/20261219092807.6KZxAwhZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219092807.6KZxAwhZ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Checksumming on output with GSO
   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ [docutils]
>> Documentation/networking/devlink/ice.rst:107: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/networking/devlink/ice.rst:83: ERROR: Error parsing content block for the "list-table" directive: exactly one bullet list expected.


vim +107 Documentation/networking/devlink/ice.rst

    12	
    13	.. list-table:: Generic parameters implemented
    14	   :widths: 5 5 90
    15	
    16	   * - Name
    17	     - Mode
    18	     - Notes
    19	   * - ``enable_roce``
    20	     - runtime
    21	     - mutually exclusive with ``enable_iwarp``
    22	   * - ``enable_iwarp``
    23	     - runtime
    24	     - mutually exclusive with ``enable_roce``
    25	   * - ``tx_scheduling_layers``
    26	     - permanent
    27	     - The ice hardware uses hierarchical scheduling for Tx with a fixed
    28	       number of layers in the scheduling tree. Each of them are decision
    29	       points. Root node represents a port, while all the leaves represent
    30	       the queues. This way of configuring the Tx scheduler allows features
    31	       like DCB or devlink-rate (documented below) to configure how much
    32	       bandwidth is given to any given queue or group of queues, enabling
    33	       fine-grained control because scheduling parameters can be configured
    34	       at any given layer of the tree.
    35	
    36	       The default 9-layer tree topology was deemed best for most workloads,
    37	       as it gives an optimal ratio of performance to configurability. However,
    38	       for some specific cases, this 9-layer topology might not be desired.
    39	       One example would be sending traffic to queues that are not a multiple
    40	       of 8. Because the maximum radix is limited to 8 in 9-layer topology,
    41	       the 9th queue has a different parent than the rest, and it's given
    42	       more bandwidth credits. This causes a problem when the system is
    43	       sending traffic to 9 queues:
    44	
    45	       | tx_queue_0_packets: 24163396
    46	       | tx_queue_1_packets: 24164623
    47	       | tx_queue_2_packets: 24163188
    48	       | tx_queue_3_packets: 24163701
    49	       | tx_queue_4_packets: 24163683
    50	       | tx_queue_5_packets: 24164668
    51	       | tx_queue_6_packets: 23327200
    52	       | tx_queue_7_packets: 24163853
    53	       | tx_queue_8_packets: 91101417 < Too much traffic is sent from 9th
    54	
    55	       To address this need, you can switch to a 5-layer topology, which
    56	       changes the maximum topology radix to 512. With this enhancement,
    57	       the performance characteristic is equal as all queues can be assigned
    58	       to the same parent in the tree. The obvious drawback of this solution
    59	       is a lower configuration depth of the tree.
    60	
    61	       Use the ``tx_scheduling_layer`` parameter with the devlink command
    62	       to change the transmit scheduler topology. To use 5-layer topology,
    63	       use a value of 5. For example:
    64	       $ devlink dev param set pci/0000:16:00.0 name tx_scheduling_layers
    65	       value 5 cmode permanent
    66	       Use a value of 9 to set it back to the default value.
    67	
    68	       You must do PCI slot powercycle for the selected topology to take effect.
    69	
    70	       To verify that value has been set:
    71	       $ devlink dev param show pci/0000:16:00.0 name tx_scheduling_layers
    72	   * - ``msix_vec_per_pf_max``
    73	     - driverinit
    74	     - Set the max MSI-X that can be used by the PF, rest can be utilized for
    75	       SRIOV. The range is from min value set in msix_vec_per_pf_min to
    76	       2k/number of ports.
    77	   * - ``msix_vec_per_pf_min``
    78	     - driverinit
    79	     - Set the min MSI-X that will be used by the PF. This value inform how many
    80	       MSI-X will be allocated statically. The range is from 2 to value set
    81	       in msix_vec_per_pf_max.
    82	
    83	.. list-table:: Driver specific parameters implemented
    84	    :widths: 5 5 90
    85	
    86	    * - Name
    87	      - Mode
    88	      - Description
    89	    * - ``local_forwarding``
    90	      - runtime
    91	      - Controls loopback behavior by tuning scheduler bandwidth.
    92	        It impacts all kinds of functions: physical, virtual and
    93	        subfunctions.
    94	        Supported values are:
    95	
    96	        ``enabled`` - loopback traffic is allowed on port
    97	
    98	        ``disabled`` - loopback traffic is not allowed on this port
    99	
   100	        ``prioritized`` - loopback traffic is prioritized on this port
   101	
   102	        Default value of ``local_forwarding`` parameter is ``enabled``.
   103	        ``prioritized`` provides ability to adjust loopback traffic rate to increase
   104	        one port capacity at cost of the another. User needs to disable
   105	        local forwarding on one of the ports in order have increased capacity
   106	        on the ``prioritized`` port.
 > 107	   * - ``misc_interrupt_rate``
   108	     - runtime
   109	     - Set the misc interrupt rate.  The range is from 24 to 124 us
   110	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
