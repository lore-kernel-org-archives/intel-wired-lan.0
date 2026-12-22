Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41EC606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 13:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=W110MGZE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPzqwEM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7AC2A80D80;
	Tue, 22 Dec 2026 13:00:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id izlg7kgxkALb; Tue, 22 Dec 2026 13:00:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD37180CBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797944410;
	b=IE8PE5dsHkU4HIWtq7BWkXMhDoFvNfZ2fpPZQauVDTDSzR0/Fk2C9mBN0JaZgFn+93W/
	 yw2jq/7uJCUeCexn5DoMLmgujLRgwcKNIjMIo6Tq4quHvUXi0MQrUJ/M2z6vRY8CgSk+O
	 et8phSNZXLNH5kIBtXxroFCT5B04OvxR9BqRlR4MZIJkmPaOM7NaLaWwXnphb5cQeQW0+
	 5OoacUtr2dcYQpxqUhuubrlnLi5mA5h4SBWtTxHCaWn3EsnZ8DxB6/kcbDbkTjyzePiSb
	 /Y16nLHdzUWu2kSwj+w+LKm6ZYPPhqYW7G9wB03Wg1pgFQ5/fq7buSM6OQiI8swpDvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8/tAa9LyNJUdvRrWUWbD/W7tW7RuwjlgqeWqAgMvUGQ=;
	b=YzedrWgrTNS4y3Jas1LsFwVyTJKYDC/H+lhI3Z1Qf+LF44znws3fIjJqXnO36nZFyTLn
	 YGoBfoskRRMfs4zt28Zndl+BvSBNC08PAb5Sb3g9FIxjEyFNQD3CrlciAChxoO6my9o9J
	 FOuYBVRfzJDbhDBc8oexJ3+4GGyC4WjOYe/9xycnryAdasmk1l0uMZRhHyGuRe7sc7KEg
	 VS4Z675O7j11GWGWwzEIqMhvoY2d8+dJgVHovS7Qvxp4NaoFK16VnXYGWpUV3Yhwj5ZSm
	 0Hns/QB5ZplroR9qWeXgFXjWsY9zLfAldDfyiaUMdql+8iZNXkybJT05E3Sg1z2aw6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPzqwEM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797944410;
	bh=8/tAa9LyNJUdvRrWUWbD/W7tW7RuwjlgqeWqAgMvUGQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W110MGZEVxmIZLm/VnhdUcag+rYnA0ZCFPD/lnuEHcJTECXsqTNmOMXdtQgbdKZd3
	 1yMyaKJfND0JssEit4YrK0rlxPKRdUBi9QnrDHVtpf4k1MA3F/K48TCyFcj7kHpJGT
	 v120Stm+8f6K7HK+4/URWiXc8RePBi8fNVpcwMyZe/Vtt5aNB4CFEkupfKFGfpBi3k
	 g7cEavZtwF6BfWWrNo+WzQtSgHEnAeN51VSfmsHqkYWZW1rF0mrb7veVmU4Z/C34UV
	 CjFxnaPAOKlHcp2LMtaGmVPSYfh02nqK2XOsASIW9PV9ftzwrMVB6RRqxEnmd1wN8e
	 HtjxqHrdF+aTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD37180CBD;
	Tue, 22 Dec 2026 13:00:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D4C03B1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:00:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0EF2780CBD
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:00:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x9oZNjmxF18l for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 13:00:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2332E80BFB
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HBPzqwEM
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2332E80BFB
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:00:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2016062217;
 Tue, 22 Dec 2026 13:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A67D1F000DA;
 Tue, 22 Dec 2026 13:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944405;
 bh=8/tAa9LyNJUdvRrWUWbD/W7tW7RuwjlgqeWqAgMvUGQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=HBPzqwEMYiKbLcil3p/MiJcTDamdvaMOHVjFkT/VmvxwnKdZj4p8vBVndQXK0t8gX
 P10YFio8W9VQ27+q2TQfj0gCo6KFEVHlaV7ztCjxQjuPA31ma4Cd1FnpEmkulDJVoR
 haxfig9oaWl22Jidpa+cy0A3GI56QSwA2b77mpZKP6stOdHU9cM6b5cdHoF5y/uKEO
 KBxtnAh5rywa9s9Bxr8sTfrT2zwsapzpiNrEKFKUEaeGniDlfLPNE8kFNqmWi38M3/
 FWabzmnKtp08plJvC4ZU0tbeM8FJ6kFZ4d652x3DlngF8wg0r0LfI0VnvRAMngNt4L
 yg3A8+fnnlm1Q==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org, bpf@vger.kernel.org,
 sdf@fomichev.me, horms@kernel.org, ast@kernel.org,
 tirthendu.sarkar@intel.com, aleksander.lobakin@intel.com,
 intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
In-Reply-To: <179790039688.3133.14912379421227096190@kernel.org>
References: <20261218094350.962097-1-bjorn@kernel.org>
 <179790039688.3133.14912379421227096190@kernel.org>
Date: Tue, 22 Dec 2026 14:00:01 +0100
Message-ID: <87bj6dmpwu.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Medium]
> What happens to the rest of the wire frame when this new check fails on
> a pool without XDP_UMEM_SG_FLAG?
>
> Neither caller drops the remaining descriptors up to EOP. In
> ice_clean_rx_irq_zc():

[...]

> So the tail of an oversized frame, whose bytes the remote sender
> controls, runs through the XDP program at EOP as a separate packet. It
> can then reach the stack through XDP_PASS via xdp_build_skb_from_zc(),
> or be redirected to the socket. The inner L2/L3 headers in that tail
> never went through the filtering that the outer frame did.
>
> The split-on-failure handling predates this patch, since it was added for
> duplicate fill entries. This patch adds a new failure reason that wire
> traffic can hit once local conditions hold.
>
> On 32-bit HIGHMEM, xp_umem_has_highmem() is only checked for mbuf binds
> in xp_assign_dev(). A non-SG zero-copy pool with highmem UMEM pages would
> therefore fail every frag in xsk_frag_mapped():
>
> 	if (PageHighMem(pgs[0]))
> 		return false;
>
> On 64-bit, fill entries still have to pass
> xp_addr_crosses_non_contig_pg(). The failure then needs pages that are
> DMA-contiguous but not adjacent in the linear map, for example with an
> IOMMU. The old code happened to work in that case on x86-64.
>
> The commit message says "In other pools, a failing frag splits the
> frame, as with too many frags." Would it be safer to drop the remaining
> descriptors through EOP here, rather than start a new packet in the
> middle of a frame?

Yes. However, this is separate bug in the drivers. They need to discard
the rest of the frame regardless of why xsk_buff_add_frag() failed.

Maciej mentioned this earlier [1, 2].

I'd prefer to keep the two fixes separate, but given that this patch
adds another way to trigger the bug, it would make sense to get the
driver fixes in first.

Thanks!
Bj=C3=B6rn


[1] https://lore.kernel.org/r/auoKvG01wDpW8uQJ@boxer/
[2] https://lore.kernel.org/r/auoL4CpJvKge6lwS@boxer/

