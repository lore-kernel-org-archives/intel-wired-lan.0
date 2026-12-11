Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D425F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=y4K6nu74;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMIlH++A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA6E840B1B;
	Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1PdREL1FpEkH; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D99CF40B5D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003315;
	b=BCgYqAABwscaLbf1JSh4UnQxvjYmr12CDObAecaGTd7PiVWP7ULBFII9Il7rzIkcxq4p
	 vKvmJbqKYwW9J7D8vQBp7LQ7G4pVQG9CTwBQm8fCMo2rjEDBPslYTyhgQxl0DyiQfyfhR
	 XvacSiAIIUBJYAg7kPgE2j918W0fnv06fEyZ/M2akW3TCZuzlW449wHwx3HADaMHgqpTS
	 sUMQzFfU6DGOJEQEJAGlStPOpq8em214GqVFVGkv8zNNkv7oNJqzmfM405gt1p8KWKVak
	 grRAbsjRFYZxeUne9AEzhgp08eNdJ4ZSyoh2nkPrHTfvqjXKPpxUq1Z38Ue4G2xUOwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=HXYtbqntz5ijOt4uUhXNaJEpj4drm7aFI81n/0aR4Qw=;
	b=oSZxtCmQEFzdAMnT2/60oWoRDlNeMUAZMhTze6EhJ+xuru/tSXCNWKgUjeTHZaaIZUbU
	 xtEg0MmFYu2JCP+aOL2O6j65Sc1Q3NbEQe5askuONVM3bSTMYHonL3Eoy2mVnQ2FQZcko
	 5Pu66ZTuCZnq5PhI7UzzwZpoSCVfPQGdqAF4/SeK8TvOP1DKi9ADNfto7oc8TndwjwvNo
	 9ZRObtd5sdYTqwknILoVt5gWz2qJTjVOXMsPWIDrKY37918nSX0SsZrPuh7zdZNy0z+Wn
	 1FX96I8wWs5sgS3VKh3DBCsyG4Ry00nhF01VrKJ/7heyYNWD1uXBUxu8R9vU563rFBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003315;
	bh=HXYtbqntz5ijOt4uUhXNaJEpj4drm7aFI81n/0aR4Qw=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=y4K6nu74DYaBmabo7aViiDirm3tHjBpY1dyY5IuBcvIITJMkmhr01Oa5nGO+GkhNv
	 ROaWN9pD9ZGr+9qOA42j3VR7WXw3YVGHJJy/a0JPtQ3STsmDNNeHLlQjc6gIJ2rPuP
	 sjc5956dby0UUb+Ek30fxosL0Z4kxHcIV9mQEDz5eV4uabwrbk9XMFUxPyMZu8mFxT
	 dOH4PJeaqnXeZSvSXQAMdeITttuALDZk/lij5HPhhaamPqp9sV8UloNuEaQ2j1+Z0g
	 rg6uFDKcfRRkh4nx79ZWnZmKMXt6PLaAr9C1gnm9r8zegWjhMebWtdEWgU/ZY3f9ag
	 panmlMyYF3HPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D99CF40B5D;
	Fri, 11 Dec 2026 15:35:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0793D762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED3C2401C7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3t2JOeKVxRFO for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 063604007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EMIlH++A
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 063604007C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BC2444512;
 Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75CE1F01565;
 Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003312;
 bh=HXYtbqntz5ijOt4uUhXNaJEpj4drm7aFI81n/0aR4Qw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EMIlH++A2NYtd4kI/EE+5UaQL9NMyomEBaw0SUZHr8349q8E3p794reDntOpxdZr/
 7tzHDiV0t+JrAKFymNQWoeVr9aqyG83yl2iJWykxWpPgzeuvBR1lN7+ri8Nsj3zZ5A
 QjzwWrdFDfSGd2hK5hlMnViYYAEVg+PByA/0GqbbHA49GBELd0KJk6Mh2Aw0wRvEr2
 jO/YFjJOIKkqv7enSEHexBl9n/Aq9VXvrPkOhJLQ3tETDmogNNMfuJfCqGq2F/vLTW
 KLdG+cc0O4nmx5eii/dQcY7cPnF3q5pFveb19/MsuZW/1Pnnxua40GLPxTV9XustmH
 5wVJq/49RGQeA==
Message-ID: <sashiko-outbox-263833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-3-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-3-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:11 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: igb_xsk_pool_disable() races with lockless
  igb_runtime_resume()
--

commit 65127f65bc84a35ce7006687a06efb2fdb643d59
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: don't touch rings that don't exist when disabling an XSK pool

This commit skips disabling and re-enabling rings that are not allocated
when tearing down an XSK pool, handling queues with no Tx ring (when VFs
are enabled) or no Rx ring (when runtime suspended).

Link: https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mande=
lbit.com/

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ether=
net/intel/igb/igb_xsk.c
> index ce4a7b58cad2f..b6234e349ef20 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c

[ ... ]

> @@ -148,7 +158,13 @@ static int igb_xsk_pool_disable(struct igb_adapter *=
adapter, u16 qid)
>  		return -EINVAL;
> =20
>  	rx_ring =3D adapter->rx_ring[qid];
> -	if_running =3D netif_running(adapter->netdev) && igb_xdp_is_enabled(ada=
pter);
> +	/* The stack can know more queues than the device has, e.g. while
> +	 * runtime suspended, which frees the rings: skip the rings it
> +	 * doesn't have.
> +	 */
> +	if_running =3D netif_running(adapter->netdev) &&
> +		     igb_xdp_is_enabled(adapter) &&
> +		     qid < adapter->num_rx_queues;
>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);

[Severity: Medium]
Can igb_xsk_pool_disable() race with igb_runtime_resume() and dereference a
NULL rx_ring or unmap an active XSK pool?

igb_runtime_resume() runs __igb_resume(dev, true) without holding
rtnl_lock(), while igb_xsk_pool_disable() reads adapter->rx_ring[qid] before
testing qid < adapter->num_rx_queues and has no runtime PM serialization:

CPU0                                 CPU1
igb_xsk_pool_disable()               igb_runtime_resume()
  rx_ring =3D adapter->rx_ring[qid]      __igb_resume(dev, true)
  /* NULL while suspended */             igb_init_interrupt_scheme()
                                           adapter->num_rx_queues =3D ...
  if_running =3D ... &&                      igb_alloc_q_vectors()
    qid < adapter->num_rx_queues
  igb_txrx_ring_disable()
  xsk_pool_dma_unmap()
  igb_realloc_rx_buffer_info(rx_ring)  <-- NULL pointer dereference

In the opposite ordering, CPU0 sees if_running as false and unmaps the pool
while CPU1 attaches ring->xsk_pool and enables Rx DMA in __igb_open(),
causing a use-after-free and hardware DMA into unmapped pages.

Later in this series, commit "igb: resume the device before changing XDP or
XSK settings" wraps igb_xdp() in pm_runtime_get_sync() and
pm_runtime_put(), but ignores pm_runtime_get_sync() errors.  Because
rpm_resume() resets runtime_status to RPM_SUSPENDED without setting
runtime_error when the resume callback fails, a concurrent
igb_runtime_resume() can still race here after a transient failure such as
-ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D2
