Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D474C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 26 Dec 2026 11:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=INL9B7NJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXzQQTox
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFF9B60608;
	Sat, 26 Dec 2026 11:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SyE5JLn1cvMR; Sat, 26 Dec 2026 11:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 052CF60613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798283299;
	b=nifuWichXXTHZ+aYF1Uxqbkb/mJ9BwzkWXhWg4Ol+bEKxZXgszwO/E4tqzK16HbKnrVS
	 qfN0wXimQ4AdjQ+MLwsXqOBUuHN5P20w5xC0GmC+JoV4KQl4LvDkRDEF3w3Rt3hwHRLVw
	 06bYCIaPNAeT+8UnWXlr1IUdP5aOO5i2oH/oGoNQgj2qT+f+vu8ucr/AKMCs8DcttOPDh
	 NMf+6LjwUzrZ9+6UK/T40hT87aV0p8ft9SYxIIYOC4aVqrmWMoZ4jyIH6zl5lRT+wRDAc
	 8HGmulnfWv0Pob1kjioPVpvhNnbu9D0Nw5Ra2EEl8uUHdQbIBNttiM1Wax/XJaFYkwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798283299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=PcsBx/s+s6sBg3RoKJk1ywAyd7i+BmkoU1yKb0Qge/w=;
	b=pEZfu+x5voXlWpO/7mPdsDmLc9mcXIIAOVImO5yp3SdY2BcraqsQ0B+SBoMAQ2apaflf
	 e0hFWX/aYqj+bVbo4DQPCaBNIXYjlhwZsxFvANfdc6wC6pFhOhln8AyQroe1Ycm7EG8ct
	 wy/CKJe92TBV2uFXo5sG8KYCUqS38myY7Xt+2k1PaLpXPmb0CBnZSsFVYXVcyZ+2vSb7q
	 lG9HKCvWSIyrbJhKLejbf4fzRUY++9hcXWSip3kzKPzTn13iMKRu6JK6QYMfwxA4aBYAA
	 Wb7Ee2TZcflrJmZVrPfinMG44foZlyr8Rdhn1zEeL8mlyfKNYvkLHBJFM0y+2y9x7cQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798283299;
	bh=PcsBx/s+s6sBg3RoKJk1ywAyd7i+BmkoU1yKb0Qge/w=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=INL9B7NJ4TzGzeq+5E3+IO16zPo2JO8RVcMw4rXGlsrJhao1/kj/bhzBSUuysycAZ
	 W1VsRn701T9jqz1WgZzQK5YnAIcYNieM3AT73L62zx112xybETOjmWFuIdYJs8Rys7
	 eqBZhHDMQxJGwqLTHMJpj5VVcl+OLjnN6PcjSnyenIp0nVHAId3SVqJnUiLPnyXgf5
	 dX47dzyZq2JpnAF0jyEbUOwcW8ng43qX2ygPPQHbSOse97XPCVkCehW1bhKbjHZHAB
	 AvXQtDVUHQ+oZRA9FynqTuqoaeHzYx2dBV67HUjh0gJlvK2M/XBRrHcETcHTPvAXQp
	 ta8T1oD1+9FpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 052CF60613;
	Sat, 26 Dec 2026 11:08:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 258E96C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 11:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0BBAF400F8
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 11:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mcMcvdKJsF3f for <intel-wired-lan@lists.osuosl.org>;
 Sat, 26 Dec 2026 11:08:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 25EC9400E4
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FXzQQTox
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25EC9400E4
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 11:08:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E272F60171;
 Sat, 26 Dec 2026 11:08:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870B71F000D9;
 Sat, 26 Dec 2026 11:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798283294;
 bh=PcsBx/s+s6sBg3RoKJk1ywAyd7i+BmkoU1yKb0Qge/w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FXzQQToxp9Flz3K1m33ZUak24GeMAuwS/Cr/08xQepdRdvrXCYwEg3OYNzh3Dn4YC
 J51GFcAaMuWpXarpXQs2pNHod4AvuVJc6KHhw2PupPvZv3OSl9BMbiWdqbjeg877kU
 NQsJuuq+FCaj+5XWjAgp0Z4e/nLbnu4ErFQJrEzyR1+mT8Pcwh6xgrD//U8IARFvw4
 WEpSxtKvC/+L9x4OT4ZA9TrJryJcAf6N5A+brQH1mxyaEOtQX+udQtMFhAtGJnw2EC
 8Gd3jeqoU/L5okZ7F+XiimuzcP9zJsQWYVQ5+gLE+6QwxlU0D/MOmylSRJ32MN2aJX
 HOw59TG/EhnvA==
Message-ID: <sashiko-outbox-288837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
To: "Shawn Shao" <shawnq1@163.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
References: <20261225110719.158631-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:08:14 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] i40e: missing Signed-off-by trailer in commit message
--

commit 1b8dd2344ae996a883a6d964335730c49c3b4c23
Author: Shawn Shao <shawnq1@163.com>

> i40e: map RDMA vector zero to its head register
>
> A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
> with a valid CEQ and v_idx=3D0. The vector check accepts zero, but the RD=
MA
> path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with f=
our
> MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the =
last
> LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
> queue-list head while configuring or releasing an RDMA interrupt map.
>
> Use VPINT_LNKLST0(vf_id) for vector 0 and retain the existing per-VF
> LNKLSTN stride for nonzero vectors. Apply the same mapping during configu=
re
> and release. An isolated register model checks the accepted vector and bo=
th
> addresses; the i40e object builds successfully.
>
> Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP dr=
iver")

[Severity: High]
This commit is missing a Signed-off-by trailer.  A Developer Certificate of
Origin sign-off is required before the patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225110719.1586=
31-1-shawnq1@163.com?part=3D1
