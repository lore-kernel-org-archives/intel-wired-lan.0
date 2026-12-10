Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDE1606A325
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1pEm3AxT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5qSF2U2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFE7081FA6;
	Thu, 10 Dec 2026 14:04:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id luGTVUdz5PTI; Thu, 10 Dec 2026 14:04:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC81181FA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911468;
	b=qcyICccbLSEa0N4EHF9bmRVnUXkz44THXzK3V1kwn233j/UoC+yDX6D9NOTxzT+IGCWw
	 DMKNcFOl0IhZNsFIMZx29dTmXk7krIes411Z3mYauUpwjYSbBvlWTFfeYRZ7yK8KLtkK+
	 nwBvEjdYzasxr3kTPLhm1NO/nPExdYTdHR3rKBB3LTMdeuqJfb2kTW0Y88p53KOjWJ6s6
	 wUQYBdfvgdSZJ7myC3TZnMVxP+svRe60ZPT1f5wTiiM36sgDqR9aLsGJZy4VAS8qkNHE6
	 aKD9K3Xorq5OG3VPqfnvCcb/S6TTjHwQnZuP6xiSl2GNI7FjVstD8znWsM5AsinPP9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=6CV3U2I5/pfzN1/04dnB7uI0TdMYkZY2i4LsfQ9JZr8=;
	b=irsUXNLbajc1pHK6kt22RVA0w8qyXEDXsSGqsSC0RWdNxRItC7FDoGQu/B6kQYkThBxV
	 3VL0YW6PjrhwRwdBeGQSlTsGztC1IHjQc2SURFdfPVyXmk9Mk92UJJg2pEeS1gCspVquE
	 +vrLim+jcjqdTXDUTVWJftqnCwfV+L+4IJKN9lz2rtzHZAjVBFItBACVfE0ljQBxEokzp
	 AJMnUyKaHwd5zksQ9vcmMbFhyzoZC867njnIloJDrOGSuyo6pXDNyzK6WtKFxcf6G5KCf
	 98AJpwpkRshLBCU8E4zBJHuBcuNpYi7U4Gs75Q1i3RdFN3q61E8xZz5N25N7Cc+Csbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5qSF2U2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796911468;
	bh=6CV3U2I5/pfzN1/04dnB7uI0TdMYkZY2i4LsfQ9JZr8=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=1pEm3AxTvWGfrjWS9ZD0w37KEJVbm5M9qIF/Mds/to2utEPaZxuKibeOIRgKQKtng
	 Ejin0RjNdRYlvQd5Uu9WGQw1QnOfrGJm89OAihJU6o0MTjO68xnz0b0SMe6hqP4t97
	 4aXwKJLAli6ETLsM0EGAxLs0wXhA+fyM2vEJ9kcJhYtd2NEPHtHS5C/VSWVONsefFG
	 LwcYzM5kZxTjnP7yOB7ejTAxuuTk6S2J02//m3eZGdhj7cQQW6EUXiZJrEaPCC+vrd
	 CsW/frvOxpzNpMUbUhJE/undNtPnzP1eaKyNglUImkIWXWHbE5agHJ59cw7K8BFIew
	 vyV5zjdg4vwIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC81181FA8;
	Thu, 10 Dec 2026 14:04:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C2ECB325
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:04:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A83F281FA8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:04:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUU-Zb1vzdBl for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:04:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C8C5781FA6
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L5qSF2U2
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C8C5781FA6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:04:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A721436B3;
 Thu, 10 Dec 2026 14:04:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30C21F0092B;
 Thu, 10 Dec 2026 14:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796911464;
 bh=6CV3U2I5/pfzN1/04dnB7uI0TdMYkZY2i4LsfQ9JZr8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L5qSF2U2256V0Lmtzn7h6tTJBU5Li74kNXzRXN6aYizpG8gc/QavRYDkwzObyhPLV
 tRihPh7Q01MMpSUkDp+mjDOiMmu6yJuJ1QjFxzC/EQ6oE67F1L2t7h7Dx/Av4zcISY
 7csGKEU6YYZzbT7D9aKyxHKP+kpy+xNs+2+kZ6jSO6HaNN+UZtzvIAoxqZsXo+4lob
 VHthgEtCSnQR1yFWWO2RIe/JMFdpTn9fLALW5imz4WmdLbm0zDfUNvwRimuhGn+YvG
 UuzemK4PahIlifpyng9uj9YLbWBcpkEGJEMSUTLXpV76HYRjAesmUCWDCM01Y5Uo8t
 /Qx1OifxLfkcg==
Message-ID: <sashiko-outbox-261227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179682504540.1751088.2207882516178221625@gmail.com>
References: <179682504540.1751088.2207882516178221625@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:04:23 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] i40e: Fixes trailer cites commit predating
  I40E_PHY_TYPE_1000BASE_T_OPTICAL
- [Low] i40e: commit message misstates PHY capability mode for
  1000BASE_T_OPTICAL
--

commit b6aace5d47f52837185cd03dc9cc7f3cf64f55f5
Author: Alex Guo <alexguo1023@gmail.com>

> i40e: report media type BASET for 1000BASE_T_OPTICAL PHYs
>
> i40e_get_media_type() maps PHY types to a media type but has no case for
> I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
> I40E_MEDIA_TYPE_UNKNOWN. The ethtool code handles this PHY type as
> 1000baseT (i40e_get_link_ksettings() and the PHY capability reporting),

[Severity: Low]
Is this accurate for the PHY capability reporting?

In i40e_phy_type_to_ethtool(), I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL is
mapped to 1000baseX_Full alongside 1000BASE_SX and 1000BASE_LX, not
1000baseT_Full.  Only i40e_get_settings_link_up() maps it to
1000baseT_Full.

> but with an unknown media type the port is reported as PORT_OTHER without
> the TP mode, and i40e_set_link_ksettings() refuses changes with
> -EOPNOTSUPP while the link is up.
>
> Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
> report I40E_MEDIA_TYPE_BASET.
>
> Fixes: be405eb0e47f ("i40e: get media type during link info")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

[Severity: Low]
Does the Fixes tag point to a commit that predates this PHY type?

I40E_PHY_TYPE_1000BASE_T_OPTICAL did not exist in be405eb0e47f ("i40e:
get media type during link info"), so backporting against it would fail
to compile.

It was added in f94234ee6d36 ("i40e/i40evf: AdminQ API update for new
FW") and wired into link-up ethtool reporting in 48becae60f7e ("i40e:
Recognize 1000Base_T_Optical phy type when link is up").  The Fixes tag
should cite one of those commits instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179682504540.175108=
8.2207882516178221625@gmail.com?part=3D1
