Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6266C606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 07:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I33cZ+o8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpFToEVL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A13440AA0;
	Wed, 23 Dec 2026 07:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6xvact3cMIKF; Wed, 23 Dec 2026 07:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87AEB40AAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012220;
	b=K0W76kCuI1goIPaJgVXnNthUjxhnRv9D7ldb9ENEB0o1ZKWWYPC7NzSgGicDEELONiWA
	 ZMZrkXHDM9NnqYskUu4Hl4MjkjaJPFuoOSlRqmr7Ve9tYmqXpoX58E81jXyFq6nDgdUT5
	 EFMayqaRiNy8p3lNnIOAom1ButeTU+OIkcihRo43/bLAxoWSF30PheDTldkEztZOHuk8M
	 1UTWJxYNtq0xSpIAP6FTXAY5wSouqMLJqokBgoIzHwJOqSR5ojstPaV62QHRCJl4WdfRh
	 CZjZO8GK7jRSQpHdCXdJ+TnfFZe/YFVCwOfTC+KRH45bGnK8qX33+YZ0udvXXADUEQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xjypd9j+NYEh0gZAojxU/xxVFttTTB1Du8siBo3tLTQ=;
	b=MfdR45b3K8utk01HfTlhLNRHh0wPSsd7KhK01kNzY60Zoz4Hnhsd5ITf90h5qB9+1QoJ
	 OnpQxMj4tBxRJVgWJS7BEc5vd4KBtUrH7DsDnA3Nq/78fz+tjjdTkImLPZIfh1YkZ3RRR
	 Etl8ZCOoPwCLubTqBF0UgnZw65EE+sbfpCNkWFeoN/JqEca2t/JoOobx4yf4hFMmtafO3
	 7rw47/f5b8wgWjN29aZSjRgl9Hsjwi7SCOkZwdQoZ9JTj5SC2PApDzK2EoFwhR/WbJSRW
	 n7sZS0HsA2BRWYFCOHLYwMwPuZFWX8SOH9ZOOOVS7DiaJHYfsjB8QhWkfvuR7nV59hw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798012220;
	bh=xjypd9j+NYEh0gZAojxU/xxVFttTTB1Du8siBo3tLTQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I33cZ+o8BoMezOB4C00g7oXtKmqoRTIRGZ8fFNeOzyb6ckxfNjDwM3WbZEHgzj/DM
	 gqhf85cKwmMfRE7kzIDu8sB9SkMFvRrheE/bxv/HqVfQroWSZ3+Jb1kgSwPyk1wU9W
	 6N4YgSN+pa3hg3rWA4GlkZLL8WwSpdLpjxl9G26bvEnmS7rSa4xaFqSWSSvIwMANpl
	 n+GZQGF4UuINP2R7/gnfME6MSGA6725hd+y0bBht62rzcTwiwHNf85fUv+H6mBx+p8
	 SZ4D2W6L9IyNtoRW7+kpvIb4O71zvkoWAqnOQWTDbxYGoF4nXu3NwNj/LRmgpD8Pfb
	 eP9yufAk8qnFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87AEB40AAD;
	Wed, 23 Dec 2026 07:50:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D62B6C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:50:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F96680E96
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:50:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLngvetEZR96 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 07:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACA0580E95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=michal.swiatkowski@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=FpFToEVL
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ACA0580E95
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798012218; x=1829548218;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=xjypd9j+NYEh0gZAojxU/xxVFttTTB1Du8siBo3tLTQ=;
 b=FpFToEVLFRADc6SCPr/wIJb+PGSiYcWtYUm5x6w1mm0TBo5i9lLn7D1Y
 ulr6amFRo60P03j8MrO8ghVIsbPWK1U7NT309l4LjO89GF1OgIz/s0OHX
 bUtbFIipT0w8R4Fyl9yCTx9PjFqLbPlnjfU2i30xto/wLVdcz4AP78y9q
 j8exhzQm+riiSzohElyqS6cZlZJen9KzQcl8XjVreNDnmwZzp95PWksG5
 g3n4WHgBO2oHQZFOA4ZOIkyu/3xn/g5Dk7D0U3CVuAFUiwaqyqEJJijq1
 0vO1eIEnbV/8H5wDV9Q+O8ZW9xJtIXtSUEMziIqz7Ptfeh4rUS6r5+Gz4 g==;
X-CSE-ConnectionGUID: ZUXy7Ir/SnObmfCfo5X5QA==
X-CSE-MsgGUID: 1++oPGwgRbCu/yqLmHYHDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7185046"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7185046"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 23:50:15 -0800
X-CSE-ConnectionGUID: /j2lMv1lQjK8NDQSyD6XTA==
X-CSE-MsgGUID: skg5GPXoREKybfjMREfAGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19939265"
Received: from mev-dev.igk.intel.com ([10.237.112.144])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 23:50:12 -0800
Date: Wed, 23 Dec 2026 08:43:34 +0100
From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
To: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
Cc: Damien Claisse <d.claisse@criteo.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>,
 "pabeni@redhat.com" <pabeni@redhat.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Message-ID: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
References: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
 <20261222163425.1504735-1-d.claisse@criteo.com>
 <SA1PR11MB6613F2B971761C19F5F966838458A@SA1PR11MB6613.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SA1PR11MB6613F2B971761C19F5F966838458A@SA1PR11MB6613.namprd11.prod.outlook.com>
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:28:00PM +0000, Ilichev, Konstantin wrote:
> 
> > > On a system where the new PF maximum reaches total_vectors, no vectors
> > > remain for VFs, and enabling SR-IOV fails with -ENOSPC. The original
> > > commit specifically aimed to preserve resources for SR-IOV on
> > > high-core systems.
> > 
> > You're right, v1 reintroduces this issue on systems with a few hundred CPUs,
> > please drop it.
> > 
> > For context, our hosts mostly do networking, so we'd like as many cores as
> > possible to process packets. With the current limit, at most 16 of our 32 cores can
> > handle the queue interrupts of a port, even if more channels are requested with
> > ethtool.

This isn't a limit, it is just default config. You can change pf max
msix using devlink.

> > 
> > For v2, I'd like to suggest a new behavior: size the PF max from
> > num_online_cpus() only if this leaves at least half of the vectors to VFs, and keep
> > the current default otherwise. So nothing would change on high-core systems:
> > 
> >                                  PF max        vectors per VF
> >                               today    v2       today    v2
> >    64 CPUs, 2 ports              36   132           5     5
> >   200 CPUs, 2 ports             104   404           5     3
> >   512 CPUs, 2 ports             260   260           5     5
> >   512 CPUs, 4 ports             260   260           3     3
> > 
> > (computed, with RDMA and Flow Director enabled, and 2048 vectors and 256 VFs
> > per device split between ports, so 128 VFs per PF with 2 ports, all of them
> > enabled)
> > 
> > All VFs that can be enabled today still could. The drawback is that just below the
> > limit, as in the second line, each VF can get fewer vectors.
> > 
> > > Could you test SR-IOV with this change and explain how the fix avoids
> > > reintroducing that regression?
> > 
> > I tested it on a host with 32 cores (64 CPUs) and a 2-port E810 NIC
> > (1024 vectors and 128 VFs per PF, RDMA disabled):
> > 
> >                                        without patch    v2
> >   queue vectors after ethtool -L       16 (of 28)       64 (of 64)
> >   vectors per VF, with 128 VFs         5                5
> > 
> > VFs were enabled with 64 channels on the PF for v2, and with the default
> > 16 channels without the patch. I don't have a high-core system to test the other
> > case.
> > 
> > What do you think of this approach? If it looks good to you, I'll send
> > v2 as a separate thread.
> 
> Thanks for the explanation and for testing this with SR-IOV enabled.
> 
> The proposed approach looks like a reasonable compromise to me. It addresses your queue-vector issue while retaining the current default on the high-core configurations you listed. The possible reduction in vectors per VF is worth mentioning in the v2 commit message, as you have done here.
> 
> Please go ahead and send v2 as a separate thread. I can review the implementation there.
> 
> Sincerely,
> Konstantin
> 

Why not to use:
devlink dev param set pci/0000:16:00.0 name msix_vec_per_pf_max value 64 cmode driverinit
and reload after that:
devlink dev reload pci/0000:16:00.0

to increase pf->msix.max?

The idea was that user can tweak this parameters. 
