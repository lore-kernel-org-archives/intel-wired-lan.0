Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AAA606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9nsxuI+9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzRCTAjx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03F8E60690;
	Sat, 19 Dec 2026 09:44:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8D93AK4CRs76; Sat, 19 Dec 2026 09:44:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B327606F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673461;
	b=aHjqYb73GmGLmO49MyEf8SqNaBg7tYSPTdhe4f8adns1XmcWACo7ckqgO0COi3K9hTiH
	 k9YDFxH+XPVqAbWXijHKttkHtN/O+ENqdqRCHqyj+ALq7HkjEVm+pKz/4OD7YNEw2rGMA
	 a3EKIm/mBo9bTvwtGcpulN1mWISb5fpAXH2iJeRFEcfsG3K3Nvt1bRBeIbBHTcm0xdGY+
	 RhuTpp6MzdrLB5PCZ0oz8rjv8cqHqWYzBFzN9TZHq9BkeFXZQI3i1VFvW6VeaF6Z/suC+
	 DJb/3o9e4gqlV/xaAukDt6DYCZY9vV02xgap0BJ2HQEwMIAFrDIYv8RhHO2QXdWkogg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=PoROGZNMRioXLvZm1/mf4v5OegI3b2x2MuajxkvXpGs=;
	b=bQ/+aFO+F6Vk8EyItEJzUKJy7dbiG9+9eCprHtY+ZiQ27+hEI+r8Rf9g7JocQu9QS22Y
	 38nH1UkUfDdtWgEmZf54DaxFeMVV2F/WOoqb0BuwdwZq2jSfPvfHQps0qkjLsDRYQsli0
	 nqZhz0/JUmyzNCd9oMQtbU6JvbIqcA7HGm8SKigMPgtQLHwjOkwflPhlmsdEDA88Yur31
	 kx67eIMvhg4NKu4LYUHdSqyls4cgCOdFD2XUhTU3cg8Cz7bCFyyxyxQBhyXBTxrKiSNaV
	 7l11YhcD1k6ENC3NZ+FD6Av1vLY+FT0J2dv3nsatFCCSaYrzeeDLdU5ELrXDi0j081Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzRCTAjx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797673461;
	bh=PoROGZNMRioXLvZm1/mf4v5OegI3b2x2MuajxkvXpGs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=9nsxuI+9kl+LadFeXx7RskwlJ8X8xqlRwXf8NLPRkkp4tDvEmBizjE1Hd2nzKi0hD
	 0DgBNCMsJHipzT0W3jK6lPu+nhRmrOHUCHW9jaUDGqj8QWEdRrbamQiuzp064m9Xpr
	 0hbh8UUikWZLjzB9FKe5s/syQDzMUVlG7WnY/Li7WjvJu6w3sg4YWPzuPmqLONDWTQ
	 oPp0D7O+JL2UWC7TjilGyR9IJnIt8xpMTpI9P+crMSEuGs0PEGL/PVyQl2K+BCbcXc
	 778BfD2RVlkAB/wZ4TFHGpAufw06atBEHkFZKW5XmC8Qid7joIZKuS65z5HM0aBich
	 Zx3pBB+qfS2jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B327606F8;
	Sat, 19 Dec 2026 09:44:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D2AEEF3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:44:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B8C356103C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vt7mgxw6mfpN for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 09:44:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B171A60690
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LzRCTAjx
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B171A60690
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:44:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA91A43482
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82DBA1F000D9;
 Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797673456;
 bh=PoROGZNMRioXLvZm1/mf4v5OegI3b2x2MuajxkvXpGs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LzRCTAjxDxfU4Y5LHiht0Z8LMea2KzbqZnseIosNh0gQpB+FwzCboycrIQ+ECrPo9
 LUBi+9+eo/+CXFIguuCU3XN8ZZspCg+GNiLoYinefg3qAo9i15m6vdD+p7vZEnJuCa
 i98MqYV6PlFZHp603dfUtcUMzpgF8jVNqo5e9050MPyi4DLqLFBFwJ1Q7uDrnCCWuC
 fSNwPb+h3t0RwY0X7q8G9MhTtgZU+biNGckYIG7O1etaazSD3Ao8AWSatnaNiO1xc9
 ENFiivON18bN2bDKif+irhmR5QlsqCnaLUzKh+nsyLC45O7AhfXnL5h5sS6TNg5YkO
 VMomju1U/sCjw==
Message-ID: <sashiko-outbox-279287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218094350.962097-1-bjorn@kernel.org>
References: <20261218094350.962097-1-bjorn@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:44:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libeth: stale Return kernel-doc on libeth_xsk_process_buff()
--

commit ba35523a213b20cb95a2d4520e11ffacc1a77512
Author: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

xsk: use pinned UMEM pages for zero-copy Rx frags

This commit looks up pinned pages from umem->pgs[] instead of calling
virt_to_netmem() on the UMEM vmap() address in xsk_buff_add_frag(), adds
lowmem and linear-map contiguity checks for zero-copy Rx frags, and updates
the Return kernel-doc for libeth_xsk_buff_add_frag().

> diff --git a/drivers/net/ethernet/intel/libeth/xsk.c b/drivers/net/ethern=
et/intel/libeth/xsk.c
> index 4882951d5c9c4..1cb5bddbc252c 100644
> --- a/drivers/net/ethernet/intel/libeth/xsk.c
> +++ b/drivers/net/ethernet/intel/libeth/xsk.c
> @@ -47,8 +47,8 @@ EXPORT_SYMBOL_GPL(libeth_xsk_buff_free_slow);
>   * External helper used by libeth_xsk_process_buff(), do not call direct=
ly.
>   * Frees both main and frag buffers on error.
>   *
> - * Return: main buffer with attached frag on success, %NULL on error (no=
 space
> - * for a new frag).
> + * Return: main buffer with attached frag on success, %NULL if the frag =
could
> + * not be added.
>   */
>  struct libeth_xdp_buff *libeth_xsk_buff_add_frag(struct libeth_xdp_buff =
*head,
>  						 struct libeth_xdp_buff *xdp)

[Severity: Low]
Should the Return kernel-doc on libeth_xsk_process_buff() in
include/net/libeth/xsk.h be updated to match?

libeth_xsk_process_buff() is the public wrapper that directly returns
libeth_xsk_buff_add_frag(head, xdp) when head is non-NULL, so its
documentation still claiming "%NULL if there is no space for a new frag" is
now out of sync with the helper it calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218094350.9620=
97-1-bjorn@kernel.org?part=3D1
