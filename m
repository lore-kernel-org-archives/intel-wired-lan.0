Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5DB606A680
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 02:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6utW7db3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ACztzIw5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9240580C04;
	Tue, 22 Dec 2026 02:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P3RfnWUjzupz; Tue, 22 Dec 2026 02:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4BA280BCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797906852;
	b=cuG4KMMVmZCn67XhmOK2fbgUxRg5f3v4B59ei4AxCgIh9zTqVJajrm7AdSD3qhll84ke
	 p1TXQQPp1CfZe7InVKmryaphngxjAcNMGcysdgidS6QFaVzcGz/jbVYcXcGBNzyz3EQwL
	 BQZnPySMH/cxASlCL07qf2QFOflU4xfShSkGdNoJ9CQnl1WdCBCKjubeyUTfFPLdGii1d
	 8ASS/olff9X9e4QjOFsgK3Du23tqaTxag+iVb1wQZbVdkGLSZ5TbejIdt11jT1T1Ohht6
	 U2Fm4yPOxOtQ9NwwteFUJdzAdZE38sOPcgIyIXD8mOZFZI96wXxi9U0wzBtlHg4oSog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797906852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7y7szDe59DD31L7ejrRC49u5MMylnr61HoKNZ8EP6iE=;
	b=bXvTspBYpYmsFJk/R2khvyDx56OW9Kk0yFxAKmZLm2ffnlC+QWYhEl1MXzd4+KVjyNbt
	 wu2OByASzzBhDeQyJ6iSvwg7EfgGShvGToXUJx1yGU806t3BKXso5ewBcNV+CQi4/rRvs
	 nw3eI7+k6ZbqINtlnrpZegCoO3haq3TlTQypxB0Nm55+lnO28nn0Aw+2Dr4fxvGKTyIvB
	 lKiRPkBhPbzCUIOvOeS1FnIbtO7QBCcVyTMyV0QhKPxjeAnFG1jLh3nsVTY4zW+KeMoyP
	 nu0kh8EykaxvkyCt4LmCvcqpJ3UOAY5aEr9w4fOUgG53OBM9PmVg6Pb2O2ob8LPzHuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797906852;
	bh=7y7szDe59DD31L7ejrRC49u5MMylnr61HoKNZ8EP6iE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6utW7db3o7r6Ck9coyRI+00zNCXWBiQ3bQ64TzE2SDhTcJy3rgmB4BD67tD5ZXaRl
	 WSmzTSZSLveQh7RYjNSwqtyNwMi7vPPBtQW1m/dVux3TtvwPyCLDMBlWW2OuLaiOrq
	 6J7p05zSMRyr4lH3iJgv2sTpC4lrDNlPwfeizphuRlYYYooLd0QbwvC1raIhgNm+R4
	 ZgAXSrw9cml8NEekAejCiwqbTCWyhfEB+dNLnLPsxfWgLhjkSPrO7igpYd2tB0TdTF
	 g/3hoDF+9hvKfW5ury6oacHj3g/11py8wCIzCVP9Wf7hDk5rP2dessz1IbYzl/wlUj
	 ji6PhXjT1Mf4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4BA280BCD;
	Tue, 22 Dec 2026 02:34:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BAA1D330
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:34:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC4D1606BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3fCX8orJg964 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 02:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92386605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ACztzIw5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 92386605EA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797906850; x=1829442850;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=7y7szDe59DD31L7ejrRC49u5MMylnr61HoKNZ8EP6iE=;
 b=ACztzIw5sxVkrkmp6riATHcfYKnpXXYFP0X6pbzU5vLpPb5sXq00h9Bo
 wyk+h7afg6QVcedZ3oFbMxAuQmvV3D1LIzduOZcfP5WAQFtdh9KbDd0Hx
 h4HTquKAeTsmLpq0HFHHlTF7KT86G24itKQw7+VQN34YOVt+QEDciw6eZ
 7Wy+Sl022gWS5B+0UcrOB/TI3oBz/21R7t67OwUlBQCUJp7dBkMdh356Y
 auXNVubSKmXw7kw/I6Nozo6oVz1VkydysadYpyE5idLMly0dfVYBKEpeD
 pgWadqZKAIGssVL1J5U3EwseSh1FMv84+VLD/V7c1IQA/+MWRH99BpB7S Q==;
X-CSE-ConnectionGUID: W0y8poc2SkyuoDXvBGF22g==
X-CSE-MsgGUID: yAsBR9leStuxMOVtYCcLZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7070758"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7070758"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 18:34:08 -0800
X-CSE-ConnectionGUID: iWUpNtS9QJ6PXzFIBht9UA==
X-CSE-MsgGUID: VJui0Ia4QAqRpogp5D8oYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18828171"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 18:34:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfphP-000000000dX-0rWM;
 Tue, 22 Dec 2026 02:33:59 +0000
Date: Tue, 22 Dec 2026 03:33:00 +0100
From: kernel test robot <lkp@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>
Subject: Re: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy
 when XSK zero-copy XDP_TX fails
Message-ID: <20261222032841.dszyqcYG-lkp@intel.com>
References: <20261221183927.15351-19-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221183927.15351-19-gsmecher@t0.technology>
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

Hi Graeme,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 484e57d2728ce26614e362891e2567e84245eab3]

url:    https://github.com/intel-lab-lkp/linux/commits/Graeme-Smecher/i40e-fix-double-free-when-mapping-an-XDP-frame-fails/20261221-113929
base:   484e57d2728ce26614e362891e2567e84245eab3
patch link:    https://lore.kernel.org/r/20261221183927.15351-19-gsmecher%40t0.technology
patch subject: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261222/20261222032841.dszyqcYG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222032841.dszyqcYG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222032841.dszyqcYG-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/ethernet/ti/icssg/icssg_common.c:805 function parameter 'is_zc' not described in 'emac_run_xdp'
>> Warning: drivers/net/ethernet/ti/icssg/icssg_common.c:805 function parameter 'is_zc' not described in 'emac_run_xdp'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
