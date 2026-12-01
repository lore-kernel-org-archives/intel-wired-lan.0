Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D794606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 12:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LW9o/OPp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crMsqrSZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17B56607D0;
	Tue,  1 Dec 2026 12:39:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wP4FyynSsPjv; Tue,  1 Dec 2026 12:39:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2949F607F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796128764;
	b=ccCk0WLn1L2sgk4Uo+PbD/PF7f+AXamfdtSHafb6iy7wBfAisfYLtZiCP4Psq4GBAr/m
	 hJ51+ZTdZjDjS4yL3sWMMD37CEFbUdTUv8sd3L4wCDWDlgv7Ly0aUlmAARTjshwiE/prq
	 7kABAP4FOimlzYPTq5iVs14M+3vEHz1Wqn+PqYjbS2GhXp5cQpF2KJHuEOdEpwDlTH8kb
	 Kf3VYRTouWdrBnVY52ghU2c5oc0qMMqITCwD6ID508rjPTi7AlfVoM+mWf5kvLx+LMkvT
	 jNBwCGLSZUoBNDNwmHMIyTgFUPrXa5GXO6oz1OQCzumxNg2YI3jsG/w0L8dtCJdg1/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796128764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=M1SYmdFe7BALv0lj9LIeV+RaNfoTb3vaTEODieEJmFo=;
	b=i6deMHVt8WfDYs7HSaRem9reob8ZKYXkm7TTgrupaoTHKDXMo49PGfxE1xpHGdjO/Ti+
	 lsMIo0F6Uoc55lJ8CWFaK2lYwQ2PwW9dI83+2ed2OhD89mi72sF4sU/EJcP8Qi+cjvSSa
	 qqtrbI89HcCPdj68AUJrZPeAFNXk/6lHxCGRmVOIVZ6SJP0AA1DI253It/+CVc7lxU0YV
	 17HegP8EnNrVEnlIQ2z5fk+sffaOtNksBxm2B+OyZQnBHVt5D0k8guLMd4FHwED3gxoIA
	 +27vdTogShEIWIFKrDxEDA2z5iFFKdsJGbV+zDN+tY7N7yhu4vsR0QhsDTCdqkThGsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796128764;
	bh=M1SYmdFe7BALv0lj9LIeV+RaNfoTb3vaTEODieEJmFo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LW9o/OPp2QSmfC5g0Q5IF2G9i3ZJZrMf4FjfQ60kZNpqDWLV4LCqO6QPJitIw0l/3
	 6pMtB9CQDoUzUDfBcVhwCKEi/ohxxD+mvPQFvGFtLNliPnUAWigXzHiEPx++XI0weZ
	 tjyaFDukWGNOsnrDCfNZgRDu3d1IVk4nQFcdM6G/SD+0k9yMA1iJn1qK4lXNxqx05W
	 kdCwDs/jUy7YeAuSjyxLdzo2JVmcOxnVjPOFs+DAZySbjChuzIbvTtANZi8QBEACkp
	 nTQBEcXHV0Ca9WpocsYzjlv9KRd8BIiUdCZy1gLS+xSIXKRQ1IoUJe+zcFDlaoYrkz
	 LxPiQeguDkVtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2949F607F6;
	Tue,  1 Dec 2026 12:39:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DB60325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 12:39:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E7BFE80E9D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 12:39:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jjUsRbX5PEpR for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 12:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5A1B80E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=crMsqrSZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C5A1B80E9C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 12:39:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AC6BF61DC7;
 Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD52F1F000C1;
 Tue,  1 Dec 2026 12:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796128758;
 bh=M1SYmdFe7BALv0lj9LIeV+RaNfoTb3vaTEODieEJmFo=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=crMsqrSZIHMd6ImtF1P1VAigt4kFpS4qFGNAEGECG6d42/fAUfrkqQ7RYHxdBiMwo
 uj+fPrGDU3odovfnkSUES/x8s3SdnxTmymKABkVfV20LsISPrc7vBJn/EKHCs2bGOn
 JOyBUm57KcjveMoe8D0++yonuMYjlyp/n55D4WNFu8a5iC9r/URRRLJWN8SwbpPNrF
 rdeEa4YRNMqE3/2U5U2RNCNsfuCxUJ7wF/gI+Hxc1soF8+FexgO6r2jVD6FLieju1A
 0FNFhyZNoQ91Nmm8PZWTqefe1Ku7/63RafHrNqrhAasvfpv+Y+FdeAkmJJtoodG90o
 4C9MCsc6G3b5w==
Subject: Re: [PATCH net v2 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com
Date: Tue, 01 Dec 2026 12:39:16 +0000
Message-ID: <179612875635.3146.8031227810272631513@kernel.org>
In-Reply-To: <20261130123737.125432-3-bjorn@kernel.org>
References: <20261130123737.125432-3-bjorn@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message makes the overflow fixed by this patch look
  narrower than it is.

--

xdp: Size zero-copy skbs from the data, not the frame size

This commit changes xdp_build_skb_from_zc() to size the skb head from the
data instead of the XSk frame size, so long packets no longer overwrite
the skb shared info. It also stops rounding the head and fragment copies
up with LARGEST_ALIGN(). Heads that do not fit in a page now get a
kmalloc'd head from __netdev_alloc_skb().

Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/

> xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
> buffer, and the skb shared info takes the end of it. A device may fill
> a single-buffer XSk frame to its end, so a long packet overwrites the
> shared info of the new skb with packet data. For example, with 4K
> chunks, MTU 3800, an xdp.frags program that returns XDP_PASS and a
> socket bound without XDP_USE_SG, a 3814 byte frame needs 256 + 3814 +
> 320 = 4390 bytes and gets 4096. The last patch of this series lets
> multi-buffer pools and bpf_xdp_adjust_tail() reach the end of the
> frame as well.

[ ... ]

> Reported by Clément Lecigne, and found again by an AI code review
> agent. Reproduced only with out-of-tree code: a test module, and the
> AF_XDP page-pool RFC on fbnic in QEMU.

[Severity: Medium]
Does this description make the overflow look harder to hit than it is?

The example needs 4K chunks, MTU 3800, an xdp.frags program and a non-SG
socket. In the baseline tree, the old xdp_build_skb_from_zc() also seems
to overflow with a common setup:

  - 2K chunks
  - no UMEM headroom
  - the default 1500 MTU
  - any XDP program that returns XDP_PASS on a zero-copy queue

No frags program is needed.

In-tree drivers reach this function on every XDP_PASS:

  ice_clean_rx_irq_zc()->xdp_build_skb_from_zc()
  __libeth_xsk_run_pass()->xdp_build_skb_from_zc()   (idpf via libeth)
  gve_rx_xsk_dqo()->xdp_build_skb_from_zc()

The pool sizes for that setup come from here:

net/xdp/xsk_buff_pool.c:xp_create_and_assign_umem() {
    ...
    pool->frame_len = umem->chunk_size - umem->headroom -
        XDP_PACKET_HEADROOM;
    ...
    xskb->xdp.frame_sz = umem->chunk_size - umem->headroom;
    ...
}

This gives frame_sz = 2048 and frame_len = 1792.

For a pool without XDP_UMEM_SG_FLAG, xsk_pool_get_rx_frame_size() reserves
no tailroom. It returns ALIGN_DOWN(1792, 128) = 1792, and libeth gives
that to the device as fq->buf_len.

The old code then did:

    u32 truesize = xdp->frame_sz;
    ...
    skb = napi_build_skb(data, truesize);
    ...
    skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
    memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));

The system page pool returns a 2048-byte fragment. Then
napi_build_skb()->__finalize_skb_around() puts skb->end at
2048 - 320 = 1728.

skb_reserve(256) plus __skb_put(1514) moves tail to 1770. The memcpy() of
LARGEST_ALIGN(1514) = 1520 bytes then writes up to offset 1776.

That overwrites 48 bytes of the skb_shared_info that was just initialised
(nr_frags, frag_list, gso_*, dataref, destructor_arg). The sender of any
full-size 1500 MTU frame controls those bytes.

The new code handles this case: size = 1770, SKB_HEAD_ALIGN(1770) = 2112,
and end = 1792. The concern is only with the changelog.

Could the commit message describe the 2K chunk / standard MTU case on
in-tree drivers and the remote memory corruption impact? It currently
says "Reproduced only with out-of-tree code". The fuller description
would help stable and CVE triage judge how urgent the fix is.

The changelogs of the later patches in the series, "intel: Copy the exact
length of XSk packets to skbs" and "xsk: Keep the shared info of zero-copy
buffers in kernel memory", don't seem to cover this case either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130123737.125432-1-bjorn%40kernel.org
