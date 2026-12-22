Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EC4606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LEi/hS5E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY+C5jOS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0808A80986;
	Tue, 22 Dec 2026 17:07:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gd_FCL00LAAQ; Tue, 22 Dec 2026 17:07:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B7C8809A7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797959224;
	b=NTI3KtteqYq7E3lsJWRJoRHmwpTbSDs+Ii+X4EmPtOiClMXFqkncArJq4ZYv8d0SgdzR
	 cmp2/EolDbxiqA6gdz1EfWf3LnAsB1deUhroGURko+nKpwz9eyDzPxWD6DnPz04vUPCIX
	 LHdsnwuHZyszjdFnS8R8mTDzhzW4IDdID+AMa7MLWaVsOVuS+xpiJDPH8EeopD+O0Rrmc
	 Q8hKJObON/5+GxrIRVeH0+gBwKOL7XZjpVNseDFPkp1CtKbz5bvC5V66eP5Ghu2Bxyut3
	 e3MOsLuC6yEy9eNGR+nu7nVeaGlUSFJelybyX8+ALinRlTWOqaOwaRia/NeOvKLIvKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959224;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=QvNbdKkz3aNS4WCAleR30Biu3/KLqQPpR21ALpTW3k0=;
	b=R+b693UlY6F2DoqlucLHqXGJCP+PmSW0XHwphSAbl0/ntDlkfv5nQtceUSWxXrU79Y7Q
	 706UyNCKORdMzyK6Y5xaYINSP4GHnkEjLYnMpvGWgHyaZ7iqvsWm8m4Lc6acqWB+GmTew
	 r/vxRH8N+Vrx6CVlaqmT0OHZ8cfSSmqfkz5myj3PxmtAWBypGqaFC0WOV+zoL3qvktg4t
	 ZukIVQvGwvvBsCQpVayOuBIUyFj2qXqg84x2pMSlxyuOPWkl3iIOEtORUgfWKWBJQxP/A
	 8vJPUC08nhYkv1FHtXYsfFueyW4lFp/n8bwXw93lv3byVvF7MjZ/omnkjEMtLw2DfYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797959224;
	bh=QvNbdKkz3aNS4WCAleR30Biu3/KLqQPpR21ALpTW3k0=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=LEi/hS5E+DabZA5qNS6EqqqY8V1fnFeeFQKKHKPX1cR7uSSdLzhqZp3GiokqUJj4U
	 0TF7N7LI5t1/YqP7qVaZbgCfy4m87TlXRL+YGFN0NUPIn9M3bq0Yu3PTDZWEE4ZbkG
	 lPipDBLREvLvjjyOSQBqRDuefEB+G6TurwtUfrOcps76M8hNi0kRcAdnrgE4HxzSh5
	 kgO0QjqMfIKLr9P6ELHL/Opomo26nm953N3EC77Hhqax6QCXoZnOlVcu9MhYqwqNkI
	 kjiWjpdRFh8H67DrNwpfu8v3SteBy/JjlTI3mHbPOfjksW4G4AFY2uneKp+bL/16PU
	 v6fK0Sy5Gj0AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B7C8809A7;
	Tue, 22 Dec 2026 17:07:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4669C105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:07:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C401608F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N-iI4U0jxOmV for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:07:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DAD660821
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VY+C5jOS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DAD660821
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:07:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E61B841123;
 Tue, 22 Dec 2026 17:07:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70AF1F000D9;
 Tue, 22 Dec 2026 17:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959220;
 bh=QvNbdKkz3aNS4WCAleR30Biu3/KLqQPpR21ALpTW3k0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VY+C5jOSWYDJhNNz7d+bpckB1qxH7ssx/WVJsGRsEQ95bVrCxOzjUCOkgk55szuNg
 N7v2YhMpA2npElWWutIqJbKRZmRrzW3QkdAjPRTfCFwvy3Gp4JpuWVRsBYwd1QUziE
 +aSktji81sGnwWiqSXkxyI+qH03wO4WB0QwAFihVTTcxxjtAA1LCMFURZBalUPkigY
 baRgkCaDv6+oL6pChie9TmLQjONZM9zvMGE+/qDHzq1vWvW9BipZGYAT8P/aITqv+U
 PNGY+VQo44dVCKFLc7U6xLBxX0G7jbKqYJjW0wSkBoBOTDFeJWTsKSGJJAg6k1UQGq
 FGVoSiRS0STUQ==
Message-ID: <sashiko-outbox-284675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
To: "Damien Claisse" <d.claisse@criteo.com>, =?utf-8?b?aW50ZWwtd2lyZWQt?=
 =?utf-8?b?bGFuQGxpc3RzLm9zdW9zbC5vcmc=?= <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261221170052.1434785-1-d.claisse@criteo.com>
References: <20261221170052.1434785-1-d.claisse@criteo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:07:00 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ice: ice_get_max_msix_amount() starves SR-IOV pool and exceeds
  HW queue limits
- [Low] ice: commit message misstates probe-time MSI-X allocation and
  SR-IOV impact
--

commit adf21c3a308631103c08b12eb3e10e2d060ea40c
Author: Damien Claisse <d.claisse@criteo.com>

ice: fix MSI-X max capped by the default queue count

This patch changes ice_get_default_msix_amount() (renamed to
ice_get_max_msix_amount()) to size pf->msix.max from num_online_cpus()
instead of netif_get_num_default_rss_queues().

> With dynamic MSI-X allocation, only pf->msix.min
> vectors are allocated at probe and the others only when queues are
> added.

[Severity: Low]
Is this description of probe-time behavior accurate?

Even with dynamic MSI-X enabled, ice_init_interrupt_scheme() statically
subtracts pf->msix.max from total_vectors to size pf->virt_irq_tracker,
immediately shrinking the SR-IOV vector pool at probe.

When RDMA is enabled, icrdma_init_interrupts() also eagerly allocates up
to num_online_cpus() + IRDMA_NUM_AEQ_MSIX dynamic vectors during
auxiliary device probe via ice_alloc_rdma_qvector().

Raising pf->msix.max also changes the default msix_vec_per_pf_max
devlink parameter initialized in ice_devlink_register_params().

> diff --git a/drivers/net/ethernet/intel/ice/ice_irq.c b/drivers/net/ether=
net/intel/ice/ice_irq.c
> index cd59579568b7e..fb48d326dc693 100644
> --- a/drivers/net/ethernet/intel/ice/ice_irq.c
> +++ b/drivers/net/ethernet/intel/ice/ice_irq.c
> @@ -104,11 +104,11 @@ static struct ice_irq_entry *ice_get_irq_res(struct=
 ice_pf *pf,
>  }
> =20
>  #define ICE_RDMA_AEQ_MSIX 1
> -static int ice_get_default_msix_amount(struct ice_pf *pf)
> +static int ice_get_max_msix_amount(struct ice_pf *pf)
>  {
> -	return ICE_MIN_LAN_OICR_MSIX + netif_get_num_default_rss_queues() +
> +	return ICE_MIN_LAN_OICR_MSIX + num_online_cpus() +
>  	       (test_bit(ICE_FLAG_FD_ENA, pf->flags) ? ICE_FDIR_MSIX : 0) +
> -	       (ice_is_rdma_ena(pf) ? netif_get_num_default_rss_queues() +
> +	       (ice_is_rdma_ena(pf) ? num_online_cpus() +
>  				      ICE_RDMA_AEQ_MSIX : 0);
>  }
> =20
> @@ -138,7 +138,7 @@ int ice_init_interrupt_scheme(struct ice_pf *pf)
> =20
>  	if (!pf->msix.max)
>  		pf->msix.max =3D min(total_vectors,
> -				   ice_get_default_msix_amount(pf));
> +				   ice_get_max_msix_amount(pf));
> =20
>  	pf->msix.total =3D total_vectors;
>  	pf->msix.rest =3D total_vectors - pf->msix.max;

[Severity: High]
Does raising pf->msix.max back to 2 * num_online_cpus() + 4 starve the
SR-IOV vector pool and reintroduce the regression that commit
ee13aa1a2c5a ("ice: use netif_get_num_default_rss_queues()") fixed?

ice_init_interrupt_scheme() statically reserves pf->msix.max from
total_vectors before sizing pf->virt_irq_tracker with pf->msix.rest,
even with dynamic MSI-X enabled.  On a 128-core/256-thread host with
RDMA and Flow Director enabled, pf->msix.max jumps from 132 to 516.

On a 4-port E810 (512 vectors/PF), this clamps pf->msix.rest to 0, so
ice_set_per_vf_res() fails SR-IOV enablement with -ENOSPC even for one
VF.

Two additional over-reservations compound this: ice_set_channels()
returns -EBUSY whenever RDMA is active, so LAN queues cannot grow past
netif_get_num_default_rss_queues() while RDMA is bound, yet both LAN
and RDMA reserve num_online_cpus().

The LAN term also uses unbounded num_online_cpus() instead of capping
at the hardware queue limit from ice_get_max_txq() and
ice_get_max_rxq(), reserving unreachable vectors when num_online_cpus()
exceeds hardware queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221170052.1434=
785-1-d.claisse@criteo.com?part=3D1
