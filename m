Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F6C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 03:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4P6Etlou;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2X2hP+7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50F3A8120D;
	Thu, 10 Dec 2026 03:05:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALKTl_Nf_GGO; Thu, 10 Dec 2026 03:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 66AF68122A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796871948;
	b=S+dohegkYboP1HQrGgQubcGHkHQCwnU78LAGBb4HLQNWS5gJfdVcgiy110HVhRCQT9e4
	 zckVXNoVHYmoHopdeibtwl3Led9NE588+R8nBwHc/S7el9kI/DBBNxFeOofTUS2ORpdqg
	 v6JEeafiiEbuYEr2g0C/a5roAdIZnW6imJk/dv09CuLBQ63uOQRdwVwWWwvGlgVv6F1YP
	 WR3+NBzbLO9gbTQxHutBYtn2F3AM1RNO09DqAHcYdyYkzOzanWBENPDYlJIJ0289z1CXh
	 Kx0DuwUgXh11K3N9wQSIWJ/3+Z0fddvXn0q3slIPLVlcaxLftZPEAmQbQsFR2pBb0UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796871948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jjKhEyvIeOiR8bB2XJdhlOS5pY6h9ymzwntfqB2WTGI=;
	b=j5DhiQAq+fnjPl++H4+15effYRO575j/M5YwFg7Y7+Euu1I1P87UbD6Quh0NMBQHBbIY
	 noer4eNKHl1Z7Szf3cvYLZl9oDv3vKd9dCgiyXbC/Mtminjbc/O2OJkYILxf4BQFVyPMu
	 7tFSYiJCnQFFlrajFt5RFmtONsK+WCt0jD+qXpdoJZ9toD/bSDpCPMYJTu4pNFpXstO4l
	 lM9N3DdXYCbRFrfX0FVuRqK54cTRx+1Omzem2CsVI64CUvVJH5HwqphNFP5Err7Z94WUN
	 PBvLe/bkkEava1iOgx1EjQDbfgx39Xm7F1nJG/00lsbPg0dB+LTTeuFz+hMWqqCZzvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796871948;
	bh=jjKhEyvIeOiR8bB2XJdhlOS5pY6h9ymzwntfqB2WTGI=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=4P6Etlouz2X/a4SLNoXVzWaTVOSLcKiSL+UUStvpe5Npn9FcOEESKCHU5V2jkDN5A
	 4fOUlA3Vyfeazc7+jZH3wHi28kvyIjEVs2w4IBAbTG48J4D7z/wW5nwnZKjeqpR0vi
	 pEjYc/56w68QEr2XUoQ7sZe/khzZxCvJbCfc+Vjf8ZEvraeVuI1vrwBBQwUSSJlzvr
	 e2b0FfJubWcds58/XTkS/H2g6XYmW/BPtvcyajQwcdossQrWr368OkhLt/XAUN/J/A
	 FkkIdVpm98sOV2xV8goLZIDPzeH7jY+bofodZH47zoQbBF/dLfb885C1XWD1zGnaed
	 hDnCFYw7wdjRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66AF68122A;
	Thu, 10 Dec 2026 03:05:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 10F87426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB05040B34
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sLQVN7sPaB6r for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF12940B54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=g2X2hP+7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DF12940B54
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B40D62263;
 Thu, 10 Dec 2026 03:05:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078801F00A04;
 Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796871941;
 bh=jjKhEyvIeOiR8bB2XJdhlOS5pY6h9ymzwntfqB2WTGI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g2X2hP+7tN0FHvvPOhISXuHAvW7k7CbkvX5ZMdrOdpcpGA37R6w65VKUpluz85JnZ
 XxGqfBhbq7xbAPgZUCtUHhJ0JWdQuglLwfyKgPlku1dh3vOmPSA1cBlYqhwjbyKmGp
 ULoRtfvXbJpW+SDl+MSvufTJBbFx6NryIw0OgjW5tH5nfAZrXEfuQyRzBD1j/ywL9p
 vCpyNGBTH+/J7r4ZQPLc9/ZrhMXzNvlYR5OBvxivAVVHXGWwiUcUbYATULsZxeHPtS
 e9xwoJ+adOMRD9vQDikMELkYE3K3O5tKaFl1aajFIQhxDs09qh3BuZd0166PZT9NTX
 bnlFhzV0dl9Gw==
Message-ID: <sashiko-outbox-260022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a
 dma-buf revoke fails
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-4-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-4-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:05:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/irdma: irdma_wait_hw_reset() deadlocks during idpf
  remove/shutdown
- [Medium] RDMA/irdma: irdma_umem_dmabuf_revoke() ignores false
  irdma_wait_hw_reset()
--

commit f3c2c8863ae9d425cb6755c5fbb7791a472f5b23
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for the reset when a dma-buf revoke fails

This commit exports irdma_wait_hw_reset() and calls it from
irdma_umem_dmabuf_revoke() after requesting a device reset when MR
deregistration fails.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index 9cc1b65eea267..7fd56a12a0516 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
>  			iwdev->rf->reset =3D true;
>  			iwdev->rf->gen_ops.request_reset(iwdev->rf);
>  		}
> +		irdma_wait_hw_reset(iwdev->rf);
>  	}
>  }

[Severity: High]
Can irdma_wait_hw_reset() deadlock for the 30-second timeout during
idpf_remove() or idpf_shutdown()?

Both idpf_remove() and idpf_shutdown() set IDPF_REMOVE_IN_PROG and cancel
vc_event_task before calling idpf_vc_core_deinit().  Once
IDPF_REMOVE_IN_PROG is set, idpf_vc_event_task() returns immediately, so
reset requests never run and irdma_hw_reset_done() is never called.

Inside idpf_vc_core_deinit(), idpf_deinit_task() unplugs the vport
auxiliary devices before idpf_idc_deinit_core_aux_device() runs
ig3rdma_core_remove(), which is the only removal path that calls
complete_all(&rf->reset_comp).

If irdma_hwdereg_mr() fails during idpf_deinit_task() ->
ig3rdma_vport_remove() -> irdma_dereg_mr(), irdma_wait_hw_reset()
self-deadlocks for 30 seconds because ig3rdma_core_remove() cannot run
until idpf_deinit_task() returns.

A concurrent dmabuf exporter hits the same deadlock on dma_resv_lock:

CPU0                              CPU1
----                              ----
idpf_remove()
  set_bit(IDPF_REMOVE_IN_PROG, ...)
  cancel_delayed_work_sync(...)
  idpf_vc_core_deinit()
    idpf_deinit_task()
      ig3rdma_vport_remove()
                                  dma_resv_lock(dmabuf->resv)
                                  irdma_umem_dmabuf_revoke()
                                    request_reset() /* dropped */
                                    irdma_wait_hw_reset() <-- waits 30s
        irdma_dereg_mr()
          ib_umem_dmabuf_revoke()
            dma_resv_lock(...) <-- blocks on CPU1

Once the 30-second timeout expires with rf->hw_reset_done still false,
ib_umem_dmabuf_revoke_locked() unmaps and unpins the pages while the
hardware has not been reset (on an idpf VF, idpf_vf_trigger_reset() is a
no-op once IDPF_REMOVE_IN_PROG is set), leaving a DMA-after-free window.

[Severity: Medium]
Can ignoring the false return from irdma_wait_hw_reset() still allow
DMA-after-free when a reset is not confirmed?

Because irdma sets disassociate_ucontext, open uverbs contexts with
dmabuf MRs do not pin the irdma module, so rmmod irdma can enter
ig3rdma_core_remove() while a revoke is waiting in irdma_wait_hw_reset().

Driver detach holds device_lock(&cdev_info->adev->dev), blocking
idpf_idc_issue_reset_event() from delivering the reset event, while
ig3rdma_core_remove() calls complete_all(&rf->reset_comp) immediately
with rf->hw_reset_done still false.

irdma_umem_dmabuf_revoke() then returns without checking the result, and
ib_umem_dmabuf_revoke_locked() unmaps and unpins the dmabuf while the
STAG is still active in hardware.

A 30-second timeout in irdma_wait_hw_reset() has a similar effect: it
calls complete_all(&rf->reset_comp) with rf->hw_reset_done false, so
both the current and any later revokes on the device return immediately
without waiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D3
