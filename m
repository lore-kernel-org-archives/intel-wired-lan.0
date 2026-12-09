Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1344606A33E
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D/ySt/yw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN3xQGJd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4A8D403F5;
	Wed,  9 Dec 2026 12:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CA4YUbuXnf-M; Wed,  9 Dec 2026 12:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF366404EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818294;
	b=OsLu3s9bT+g19rmdNg0tkwVJuTVGtKZLSSkYLNs648GUn3/wdmHY/FACsGgdrADT0MMd
	 YZ0zJ6w/NcCn0seFGLrNk3Wf8o9LRn/wOCetNYotK83LU6UbCu0FmetVQhoeHZLwMrtuL
	 6WBqI7Q2lIZir9IYWHofJQi9BCuNoLQ2rWj7XmZqvn3ATgMDAn9QOdaINRYwTX+d6JsD9
	 +FSVRl6D05blvj/qjVzq61RPF6FGZNcrWyqPwzjk2JHM+F+ylBgUrRgK0Fbc7aaxxNTH5
	 LRE3L3+4cNrcGYmgqTn0+UsjRtDRxgnmgtIh1bTBrUWkI0apWhqt4UwfaSkLTEP9wnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=HoFFsF4VPG5lSI2betK91J30w3qnq6qy6v04ha7SPao=;
	b=Hyx37FlH9sj/5IFzRLtlmCkO+4wHzbeqhL2Gii8yJqxjwAdVv+2FPUQaClRhAzhWj2SW
	 Xeal4RRiw/hwBEpHYJ0p9K7iBcTuVbta94VymskG8FE8mNPnz+PvCm2cm3sSgRTCgGC4r
	 0aJToDj0H4LinONkHQ6cnAgfl0pcOdVDDDwQMGWMJBnvyZINP3L1GC+uh9FVqo3/02i7K
	 LMy2iaRfKyNiTxAzSAH8OGdMGRAm8am3196rZbOoAT6PKmxYMtyO0n3hOfblQP2p9RO0u
	 vNivsN8k0KPvo4BjLLEtX/Ua4MrnqGXJcBrPf9814ZLntlbmIvj2xZ+lbeoM1WoL2Qg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN3xQGJd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818294;
	bh=HoFFsF4VPG5lSI2betK91J30w3qnq6qy6v04ha7SPao=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=D/ySt/ywJy7XLThGwID/FWANpq7BFYJwVYqFDedwDaV+1l81GalYuyz0qpa2cn4AA
	 obx5v8lPdacIlCbgjyGx+IhJhzAaPoBB+ZGCbrQNieMSXGe043xIOewnJisu39k6MI
	 3r0w9lDJVJwPXBdc28Hmnt7uQpUG9P1BUva2CqlpYflesarv3PKBvbSjvFnlhCAhca
	 375rEykTT4MDp3Zp2f1EnKQbGTgB5jfXDbKrNMCPJeplyS6egD52tmJ8/cJ3RU0qLK
	 Icpt3rexQqAekLHc8R7MidJHMfzdHBwTQPRtG7Ls9VQiI/LcbzmLBQxXZXvgRnYhy2
	 w9m7jQTydRTQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF366404EF;
	Wed,  9 Dec 2026 12:11:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7EAE4DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9E15404F7
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kW3NK3kCrTtz for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE305403F5
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=cN3xQGJd
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE305403F5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00EB761D0C;
 Wed,  9 Dec 2026 12:11:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8CA1F00936;
 Wed,  9 Dec 2026 12:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818290;
 bh=HoFFsF4VPG5lSI2betK91J30w3qnq6qy6v04ha7SPao=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cN3xQGJdeCiXPNBtNRsrzJqRD39W7FE5KV4qgH8OG1b7gXS9KlVzrM0NyQPuNsnxu
 V3KT0u7wugjarbOaHyWJHEImbmT7iyiBoPksEXk7O/v/NOM9B0yozhQsZHepcFC6zO
 4uzJmRnBXqVA3xVVzrO/0+xiNO05zF2Ztl91CL84zxekM9dJkg6OrocvH/pOdP8VB7
 fzNZtxYyKpoMSAlNPHG0Gl00F4ProYMFHIwgbZvkMiEJzWvHnEtOjvINqg0NQozb0D
 gp4K4C8hoFhDl3f2PZ2v8KAR9w6ptVFH5r8GyTculqj1I0cUBnfOBxzI1Mj+1NDvYj
 1jYlu4rVw+ciA==
Message-ID: <sashiko-outbox-258699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 11/11] selftests: xsk: add a case of invalid
 USO requests
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-12-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-12-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:27 +0000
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
- [Medium] selftests: xsk: USO_INV_SPLIT_HEADER skips headers in
  pkt_generate()
--

commit 2680b77b7b3a53ee3cf02449b0ee05a61a2e02dd
Author: Magnus Karlsson <magnus.karlsson@intel.com>

selftests: xsk: add a case of invalid USO requests

This commit adds the USO_INV_REQUESTS test case to verify that invalid
USO requests are dropped and counted in tx_invalid_descs, while valid
requests at the protocol and MTU limits still succeed.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testi=
ng/selftests/net/lib/xsk/test_xsk.c
> index 00d04663b28fc..6193381820dfa 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -2838,12 +2854,330 @@ int testapp_uso_mb(struct test_spec *test)

[ ... ]

> +		case USO_INV_SPLIT_HEADER:
> +			req->nb_frags =3D 2;
> +			req->desc_len[0] =3D hdr_len - 1;
> +			break;

[Severity: Medium]
Does USO_INV_SPLIT_HEADER actually generate valid headers for the split
packet?

With req->desc_len[0] set to hdr_len - 1 (41 bytes for IPv4, 61 for IPv6),
the first descriptor is shorter than MIN_PKT_SIZE (64 or 88) and
PKT_HDR_SIZE (44 or 64).  When __send_pkts() calls pkt_generate():

tools/testing/selftests/net/lib/xsk/test_xsk.c:pkt_generate() {
	...
	if (len < MIN_PKT_SIZE)
		return;

	if (!bytes_written) {
		gen_pkt_hdr(xsk, data, pkt_nb, total_len);
		...
	} else {
		bytes_written -=3D PKT_HDR_SIZE;
	}

	write_payload(data, pkt_nb, bytes_written, len);
}

On the first descriptor, pkt_generate() returns early without calling
gen_pkt_hdr(), leaving the headers zeroed (aside from uso_tx_meta()
writing udp->check across the descriptor boundary).  On the second
descriptor, bytes_written -=3D PKT_HDR_SIZE underflows u32 to 0xfffffffd.

Because the headers are all-zero, xsk_tx_uso_validate() will still reject
the packet even if the kernel's split-header check breaks, turning
USO_INV_SPLIT_HEADER into a false pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D11
