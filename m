Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30337606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ip3FzZTT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9Ae9ypv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C4C3403F5;
	Wed,  9 Dec 2026 12:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6tnyFWI-O8Wc; Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CD9640434
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818285;
	b=fv5lLiZNwWVAIXVwHrKgRVnv5jkWdRJyYmknBm+CFyHMYwd+XVTpN6mZZeAFgzv/LK/e
	 sZmr6YfKTdNx0jD1TiZU36ofcHZE6d0iLo0AJ0mXXCVwI25dQHvcvnHMe7bI4CwCSyCaH
	 8CiGOvaeURn3Vmy7YDHNgKDjiLXNImK2lx8zDHuEiZVzBaHq3ufZQWVmuXCaIDXBLxqmK
	 yHPecjX/i1HPfWS97AW9IuZw65VVIiejg7fVGOh4lgwQyHtEtzO2hDdGd8u4F6hZ3JU3Y
	 kbsZ9K6MuoMLCTF5OsATMOG5ahglJTghCf2kh16CawwSfj4IB/UE+Xp5yVyFjqPdhmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=SrL65zd/eSXPTnW/haWUsuAFWQBBDvqsOTdPLcPzN68=;
	b=UaOyd5ljCiO292GUPCIHTSEEvRHdTuOtg6i8x+Oog6L4ju4mSKSj86vqYj6iFzSsKdlK
	 5lfOEJKY+N09+Ynl6DegN9Q5bIk/isUrbb/zlLnZ51q+dzQ9W1Pzt3DMZTCrr7pgCJ36W
	 CImXszUioNHRaAH8s4JRqnkfehlMNpUfcLEMjDtWTJHZki9iIDIK6tO6u11EWZjyfIcXp
	 3cYG8AkwI34GU07o0Yw0/eK9jBi6F1oS+3TjNv66L/iGJrLlgRIXYTDrDT8lc9NsL3sl6
	 UAU5xXvGHGC+txjVQC+9ELQUdI/Wh3mQXnAf+6wg3zLe5RCVosEVshNAKt773hK8lCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9Ae9ypv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818285;
	bh=SrL65zd/eSXPTnW/haWUsuAFWQBBDvqsOTdPLcPzN68=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Ip3FzZTTO4lF+z08pRw8+U6SVMPwIwjD2g2BNOqotlkWAEF1fzOc6PUuPVGxbo5GD
	 TNd8IS3OhR6+mjaay82h5JXAuQpAl3Ew+zl4xD7EkfbS+ANJzRCwWhfvkJyxtHUVV9
	 xZi1m9LeXZVYVz/zxBIALSpozIpwXB4KVrPxzkxarUAYhE7lnDRLtnPB/rk0n94bPz
	 rRAtwiM4Szzo6+UBdTgAJZMgJTuTjk2I5+A6ArnzR82n+YCK4drKtxT5HDCf3MDTbN
	 YQRk5rdMFkITu1WCrJxaTg0xqDFabPtOxP/SS2oZXcs6KqjQYuISI5SJtZ1xI63KVk
	 cvG8cRAEIrzNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CD9640434;
	Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 31DB74DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1856540497
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tc9xW6sfRn2B for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21DF2403F5
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=X9Ae9ypv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 21DF2403F5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA07E61CDA;
 Wed,  9 Dec 2026 12:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D150B1F00A04;
 Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818279;
 bh=SrL65zd/eSXPTnW/haWUsuAFWQBBDvqsOTdPLcPzN68=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X9Ae9ypv9gagacXhSwmGES3xa26G+kH3nrp9mdlrtKDBSmdiK3wAcqFHLu25opjJ7
 N5NxFHO6VySrAXmUnodBOUMp9mUlfX/zh/3C9R6KldWx4LI2oG52bq5SrEBv2hsRw8
 XdUcjuYhRSm17wIF1HXw72P4GUcLzl53zyZQGL46Q4uoQl7K2ju4FxhYGyWSqUyf6Y
 allPVoQx8wJd5D56SPhKF1KoOYoUpgEv8UNmYFq7S2f2W1SG4dmP8j/jOoijmUtERU
 CsiLKjRgqIs+RCVPlbR+LdeRAL/baaE1vPnxv1ydbki6VPVkKjH5efntPJthwuigX3
 3i+QScjJJl4eg==
Message-ID: <sashiko-outbox-258695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 07/11] selftests: xsk: send packets with Tx
 metadata
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-8-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-8-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:17 +0000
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
- [Medium] selftests: xsk: __send_pkts() calls tx_meta() without
  generated headers
--

commit 38579cdfde1f442059e1272e0dc87391e3740592
Author: Magnus Karlsson <magnus.karlsson@intel.com>

selftests: xsk: send packets with Tx metadata

This commit adds Tx metadata support to the xsk selftest framework by
configuring UMEMs with tx_metadata_len and invoking a per-stream tx_meta
callback in __send_pkts() after generating packet headers.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testi=
ng/selftests/net/lib/xsk/test_xsk.c
> index b1b6a248e333f..75eb4ee929ce2 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -1464,6 +1469,14 @@ static int __send_pkts(struct ifobject *ifobject, =
struct xsk_socket_info *xsk,
>  			if (pkt->valid)
>  				pkt_generate(xsk, umem, tx_desc->addr, tx_desc->len, total_len,
>  					     pkt->pkt_nb, bytes_written);
> +			if (!bytes_written && pkt->valid && pkt_stream->tx_meta) {
> +				void *data =3D xsk_umem__get_data(umem->buffer, tx_desc->addr);
> +				struct xsk_tx_metadata *meta =3D data - umem->tx_metadata_len;
> +
> +				memset(meta, 0, umem->tx_metadata_len);
> +				pkt_stream->tx_meta(meta, data, pkt, total_len);
> +				tx_desc->options |=3D XDP_TX_METADATA;
> +			}

[Severity: Medium]
Can pkt_stream->tx_meta() be called on ungenerated packet headers when the
first fragment is shorter than MIN_PKT_SIZE?

pkt_generate() returns early before calling gen_pkt_hdr() whenever
len < MIN_PKT_SIZE:

tools/testing/selftests/net/lib/xsk/test_xsk.c:pkt_generate() {
    ...
	if (len < MIN_PKT_SIZE)
		return;

	if (!bytes_written) {
		gen_pkt_hdr(xsk, data, pkt_nb, total_len);

		len -=3D PKT_HDR_SIZE;
		data +=3D PKT_HDR_SIZE;
	} else {
		bytes_written -=3D PKT_HDR_SIZE;
	}
    ...
}

In commit "selftests: xsk: add a case of invalid USO requests",
USO_INV_SPLIT_HEADER sets desc_len[0] to hdr_len - 1, which is smaller
than both MIN_PKT_SIZE and PKT_HDR_SIZE.

pkt_generate() skips header generation on fragment 0, leaving the headers
zeroed or stale while uso_inv_tx_meta() still writes udp->check past
tx_desc->len.  On fragment 1, bytes_written -=3D PKT_HDR_SIZE then
underflows the unsigned u32.

Because the headers are ungenerated, a kernel regression that failed to
reject the split header would still drop the packet in
xsk_tx_uso_validate() for invalid headers, making USO_INV_SPLIT_HEADER
silently pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D7
