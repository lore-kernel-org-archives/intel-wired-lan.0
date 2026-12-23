Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E7D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 13:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PPpx3NO7;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iKHbdnWZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B480480F36;
	Wed, 23 Dec 2026 13:18:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sf3yRFXF8dKr; Wed, 23 Dec 2026 13:18:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5DC880F42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798031923;
	b=nZzoO+FNBBY2R0VQ4wHDCmJKld8nDcVya2F9dvLYdSPRIbKUEPKwYbo/wCDeSMjI0Fke
	 GGA1h1WoyGh58iCRBNOOxO4SZuTHs6mZxgr49S360Wq2YgtIPSQFPFNYPgvDaHrpGutM2
	 AuyZT7+MTqezxiUGwdS3aPt5dBEVdrbk31tq3ExcTJuhn360oObkneSsSGjYtbete2yCN
	 Q5zsuDeqa7Vv6PLHsWK6PcWYCM2blcGHBvc0ANOFq+Kp807GUrTKPe3M6h7V0KB/954Sy
	 H11oDNz55SYo5l1xWaCXKkXd+JmChiRVoNofQCnfgaxP/Krb/Ro7upR64nmBflaUDNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798031923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JA6abHd1pvtY0qDWnqwZvrEgkg95SUrH4QumilbRp10=;
	b=QYih4TW6PzkeWavhA1EHbLANbOFTlo9GF0SxmHYkDoqRUY1I9McN4mdJhMoLZoILmINy
	 kAerOCMVwf5KlLWWB4eil9w7/JsQahJgCsrwIyR0kTxthqKtifdV37k/8WVN0HUVZVlNI
	 /Si1GDAXrNKJ5CM32HL0ZyT/MZcxZYRIx6uhrVkpMAXoIg5ZZvjHWRDKZpgZWJ6M0YbvN
	 GunOUI43xD7H8rsVZjx1PPgTjmtXPe2aWWvDOVB7xH2bjbSuDR9XsXmKScL+V7odNoD4F
	 M2qEOozCXPxkYoI7kTZgouexUNzL+KbKqKYsDM7uZyy0SvYeW12I+vi+DDhnqYwIHBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iKHbdnWZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798031923;
	bh=JA6abHd1pvtY0qDWnqwZvrEgkg95SUrH4QumilbRp10=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PPpx3NO7+D/nRoEd0nKtKJghVNi5Xsn5UQ81o8RoUEqzo4QICDkz8ffm6X6w/mFfy
	 fK7H0lj2YgzOtmh7Mrp0TKcdP+gJx+5m6mjeeGBQnILJHvCv106mEi2Co+A/rBzydo
	 m6JLCq+/KtCsSH97e9gvL3pj/5UzpuSyZj9etIOF3Wyhz0s+6f+tOwqAyI7j6O8UwX
	 eqUCLFO71/Tt0T9v2u7zSQtn0DEbUgdAMpEDR3PPqOD+z3qIH7dz1cgDH66WlBBqa4
	 dkS/aqYy6tqxHditwhslYMus6ukWNgmuv8gQi6MroszVt3L+2Gcwi8nGGdRzz7VtUq
	 m3Sf7tE7DHoFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5DC880F42;
	Wed, 23 Dec 2026 13:18:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 357901A6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:18:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2729380F42
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:18:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fyK-XQMa13eG for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 13:18:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 50AA680F36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=michal.swiatkowski@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=iKHbdnWZ
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 50AA680F36
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031921; x=1829567921;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=JA6abHd1pvtY0qDWnqwZvrEgkg95SUrH4QumilbRp10=;
 b=iKHbdnWZQnoNOI4YmpWlOcy/9mU6c45PHkdKZFhQkCOi41KRX5dxdoHi
 N5BFdgnRz11XGsT+nhJhcHVHELAaKSSUnf5+Qs+HxD8krtN5mZfb3W9dY
 IwNyw/ttkgiF3DxmP0zH0lf7y/YW3Iis9110tAiCIqEYvjhjLx8K43IrF
 bLNbYZqQsjZJZDPl8F2Ru8kRdtezDlsTvBw+C9PzT9mjLG+PibOqR87Xm
 iW1WNPz8psaIl/Ar6g1ZBo6X0tKzy295dku58INwyv6N0VbB/KQ06v1Hv
 FEAM9Ir2vyLJabfU8kSixqx/Ob/J0Ff4VC5K1yUlL0KxozlfAq4HCJLgT g==;
X-CSE-ConnectionGUID: a5xQ1MMgS7e+KeEIVaezsw==
X-CSE-MsgGUID: Ew0SXy95Qr+YOLsm7c+qEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7008524"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7008524"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:18:39 -0800
X-CSE-ConnectionGUID: +PPAA+CqRHiFaS1ea1LFgA==
X-CSE-MsgGUID: l/M3EpeHR5Sq4478qvoA0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19023814"
Received: from mev-dev.igk.intel.com ([10.237.112.144])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:18:36 -0800
Date: Wed, 23 Dec 2026 14:12:05 +0100
From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
To: Damien Claisse <d.claisse@criteo.com>
Cc: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
 "jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
 "aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
 "maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>,
 "pabeni@redhat.com" <pabeni@redhat.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default
 queue count
Message-ID: <ayvIpcAUnOzc/VrF@mev-dev.igk.intel.com>
References: <20261223114740.1528885-1-d.claisse@criteo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223114740.1528885-1-d.claisse@criteo.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:47:54AM +0000, Damien Claisse wrote:
> Commit ee13aa1a2c5a ("ice: use netif_get_num_default_rss_queues()")
> lowered the default number of queues, and stated that ethtool can still
> raise it up to num_online_cpus(). But it also lowered pf->msix.max, the
> maximum number of vectors of the PF, to what this default needs. On a
> 32-core/64-thread host, "ethtool -L <dev> combined 28" is accepted, but
> only 16 queue vectors are allocated and queue pairs share interrupts:
> 
>   ice 0000:45:00.0: Failed to allocate 28 q_vectors for VSI 6, new value 16
> 
> Although it is possible to work around this issue with the devlink
> parameter msix_vec_per_pf_max and a reload, it looks preferable to have
> sane defaults for most use cases.
> 
> The vectors above pf->msix.max are reserved for VFs. Size it from
> num_online_cpus() as long as this leaves at least half of the vectors to
> VFs, and from the default number of queues otherwise. This way, systems
> with fewer cores can have one vector per queue, up to one queue per CPU,
> and SR-IOV still works on high-core systems, where nothing changes.
> 
> All VFs that could be enabled before still can. But depending on the
> number of CPUs and VFs, each VF can get fewer vectors, and so fewer
> queues, especially when the number of CPUs is just below the limit, as
> in the second line:
> 
>                            PF max       vectors per VF
>                        before  after    before  after
>    64 CPUs, 2 ports        36    132         5      5
>   200 CPUs, 2 ports       104    404         5      3
>   512 CPUs, 2 ports       260    260         5      5
>   512 CPUs, 4 ports       260    260         3      3
> 
> (computed, with RDMA and Flow Director enabled, and 2048 vectors and 256
> VFs per device split between ports, all of them enabled)
> 
> The issue was found on a machine in real use. The fix has been tested on
> this host, with a 2-port E810 NIC and RDMA disabled: with 64 channels,
> 64 queue vectors are allocated, and all 128 supported VFs can still be
> enabled, with 5 vectors each as without this patch.
> 
> Fixes: ee13aa1a2c5a ("ice: use netif_get_num_default_rss_queues()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Damien Claisse <d.claisse@criteo.com>
> ---
> v2:
>  - keep the default number of queues if the PF would otherwise use more
>    than half of the vectors, to preserve SR-IOV on high-core systems
>  - mention the impact on vectors per VF and the devlink workaround in the
>    commit message
> v1: https://lore.kernel.org/netdev/20261221170052.1434785-1-d.claisse@criteo.com/
> 
>  drivers/net/ethernet/intel/ice/ice_irq.c | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_irq.c b/drivers/net/ethernet/intel/ice/ice_irq.c
> index cd59579568b7..15e7cdef969d 100644
> --- a/drivers/net/ethernet/intel/ice/ice_irq.c
> +++ b/drivers/net/ethernet/intel/ice/ice_irq.c
> @@ -104,12 +104,19 @@ static struct ice_irq_entry *ice_get_irq_res(struct ice_pf *pf,
>  }
>  
>  #define ICE_RDMA_AEQ_MSIX 1
> -static int ice_get_default_msix_amount(struct ice_pf *pf)
> +static int ice_get_default_msix_amount(struct ice_pf *pf, int total_vectors)
>  {
> -	return ICE_MIN_LAN_OICR_MSIX + netif_get_num_default_rss_queues() +
> -	       (test_bit(ICE_FLAG_FD_ENA, pf->flags) ? ICE_FDIR_MSIX : 0) +
> -	       (ice_is_rdma_ena(pf) ? netif_get_num_default_rss_queues() +
> -				      ICE_RDMA_AEQ_MSIX : 0);
> +	int target_vectors, others, rdma;
> +
> +	rdma = ice_is_rdma_ena(pf);
> +	others = ICE_MIN_LAN_OICR_MSIX + rdma * ICE_RDMA_AEQ_MSIX +
> +		 (test_bit(ICE_FLAG_FD_ENA, pf->flags) ? ICE_FDIR_MSIX : 0);
> +	target_vectors = others + num_online_cpus() * (1 + rdma);
> +
> +	if (target_vectors > total_vectors / 2)
> +		target_vectors = others + netif_get_num_default_rss_queues() * (1 + rdma);
> +
> +	return min(total_vectors, target_vectors);
>  }
>  
>  /**
> @@ -137,8 +144,7 @@ int ice_init_interrupt_scheme(struct ice_pf *pf)
>  		pf->msix.min = ICE_MIN_MSIX;
>  
>  	if (!pf->msix.max)
> -		pf->msix.max = min(total_vectors,
> -				   ice_get_default_msix_amount(pf));
> +		pf->msix.max = ice_get_default_msix_amount(pf, total_vectors);
>  
>  	pf->msix.total = total_vectors;
>  	pf->msix.rest = total_vectors - pf->msix.max;
> -- 
> 2.53.0
> 

Don't you think after the changes someone can come up with the same
issue from the other side (previously I have X MSI-X on VFs, now I have
less) and publish a fix?

Anyway code looks fine, I am not strongly opposite, just don't want
everyone to tweak this in code when devlink + ethtool allow any changes
to MSI-X.

Reviewed-by: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>

Just curious, do you really have better performance with this number of
queues? I remember mailing thread when the
netif_get_num_default_rss_queues() was introduced and most comments
around that was that it is wasting of resources to set queues to number
of CPUs. For example [1] or [2].

I understand that devlink reload is less handy to use than ethtool (as
you said, you have to remove VFs etc), but can't you just set default
you want after probing?

[1] https://lore.kernel.org/all/20220128142728.0df3707e@kicinski-fedora-pc1c0hjn.dhcp.thefacebook.com/
[2] https://lore.kernel.org/all/1339595955.22704.352.camel@edumazet-glaptop/

