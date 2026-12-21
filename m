Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B7E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 08:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fJHVOM2X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MON++Fo6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3F2260621;
	Mon, 21 Dec 2026 08:47:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3IkxIYtC4Wh9; Mon, 21 Dec 2026 08:47:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F85C60622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797842864;
	b=faN7krcn/7aE7XyY8vCUe/MVsFR4RJv54FMmR70alfE+I9ziF/sDmIMrTAi9BcNGUxjA
	 +AhDIVK1GPkRc9FjOHxQ4I0Sls5YHQRPXltI/H+dbaXSJsmQdCD4lNJKKljqU5BI0I1Gx
	 Bl0j+iJgypFF62+dtFLp9XEpn6DFfK0X/+USNQ8OD8aKJvvH7IZfJMoJbtk0anWzXB4je
	 Djm1wNp8mDIV4DNpHR3R3CMvZZfVehCc1azgv073JYBFov1p6htygwYE09IPPPeZkIGyn
	 oCT/Wy8BPMW4TdTLCEIHJgOCclpYAectuqUEpOWXpZMDk2iTCw17UiBFTuAdd8XBULw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/k8WmLGQZePlCZ8wf8JwQj53+EpU848LNEn40MGAmq0=;
	b=CNjw5RJMAKd2+PYVLzZZpF0UCr7kmCN42cq8nTWfFCH96voUyC0KA6Be/2OB3J2aCvl+
	 hVib9tzDCbsUn4bcLO93vccFOq/s+a9wVxMOsmp+rYTKcKh/dbWi7dknpB5skIEgC4Ce5
	 CaWO/4UGSlvzOlRWN/6bis8xpHsE96vmmFQytrQT3ZXczVqpkw8AqZFXAjUR7PwqHCzfW
	 TTwkp2KrcBwa0gw3N95gLXiILf1XYc9CJIS77Qp0NpKSJReZF8IG8edZJeHI+Vy3megTB
	 IlcliBRtRO6c1cyCpb2VzM/Vir3NxtMzcx0sfHig0JiwxH8DqAsolW/9yswXDN4PMUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MON++Fo6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797842864;
	bh=/k8WmLGQZePlCZ8wf8JwQj53+EpU848LNEn40MGAmq0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=fJHVOM2XVYxVYD9m9kbJpbR1jiCQ/fA1E620gp3yABR4aSZuUN/5wXfjKWfPaWhSF
	 wN2+6NtDlfr2oVB5P+vZP8mGC7+DkqgyVcGfIFfuQ8FAE+H0yjQVE2m2Qoi0Ss6rIu
	 pmGtXfYWvoaN6eW/pqq3p+ipk2IqD1BOkdkqhbm/5Ykm35U9hFM7EWyT4OYn954CC6
	 GXjieudS76ig+hrUzLHPVS3dbOb0DyIv6Xhs2e7kyprJc90qx1X/QjH3yWi1VYiShB
	 eYsuVqg/4mKc3qW4VsLHYUzSYITzv9OMgYtiHEaZ8X7vffeAFoPMtLldo9E/ynt6FX
	 jdJGkGOAJ3YwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F85C60622;
	Mon, 21 Dec 2026 08:47:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 70B1D105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:47:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 56FC360622
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:47:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R2hpHLBlGSNQ for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 08:47:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6416260621
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MON++Fo6
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6416260621
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:47:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 75FEF4391C;
 Mon, 21 Dec 2026 08:47:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D471F000D9;
 Mon, 21 Dec 2026 08:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797842860;
 bh=/k8WmLGQZePlCZ8wf8JwQj53+EpU848LNEn40MGAmq0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MON++Fo69Eh2NNlSY6YGV7cPtAPCv8kA99PsO5zmT/i0ykiSJr+euDLGh5clpFmT5
 +BFeAgFY/XGRYxwgJ6TnLwBDOltYJpeV7wOAD9SsNBqcnjS1ODLjECn1LiAau1TTB6
 JWr6Lk+BxIVaq+O9cFoA3GZqobNM1BYr+PzYaDwFr3mHp9bnT4LgqzjAsm0f+ppoGX
 nlYm7a9luy06KulKauHrj/QMbSccBzQFywFGtlndJydw2oIBA2+fUOo/+/diXJ3qE1
 JTPUM0vHFToCTVPd77azTDc5Qr3fQ7TtXrHPxzJM02g/limO8gWd4pqZ7WV5w8bhXC
 etiG0eyo3IGkg==
Message-ID: <sashiko-outbox-281264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] e1000e: close interface if reopen fails after
 offline self-test
To: "Ziheng Wei" <zihengw03@163.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261220084649.83189-1-zihengw03@163.com>
References: <20261220084649.83189-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:47:39 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] e1000e: PHY left powered up when reopen fails in
  e1000_diag_test()
- [Medium] e1000e: AMT hw control released before netif_close() in
  e1000_diag_test()
--

commit 904128ee6ba29fb1928af89b13f122f1f65ee116
Author: Ziheng Wei <zihengw03@163.com>

e1000e: close interface if reopen fails after offline self-test

This commit checks for e1000e_open() failure after an offline self-test
in e1000_diag_test() and closes the interface via netif_close(), gating
e1000e_close() on a new __E1000_OPEN state bit so the resulting
ndo_stop() call is a no-op.

> diff --git a/drivers/net/ethernet/intel/e1000e/ethtool.c b/drivers/net/et=
hernet/intel/e1000e/ethtool.c
> index 6f45a37b17d4c..28634b036ec90 100644
> --- a/drivers/net/ethernet/intel/e1000e/ethtool.c
> +++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
> @@ -1854,8 +1854,18 @@ static void e1000_diag_test(struct net_device *net=
dev,
>  		e1000e_reset(adapter);
> =20
>  		clear_bit(__E1000_TESTING, &adapter->state);
> -		if (if_running)
> -			e1000e_open(netdev);
> +		if (if_running) {
> +			int err =3D e1000e_open(netdev);
> +
> +			if (err) {
> +				e_err("Failed to reopen interface after offline test: %d\n",
> +				      err);
> +				eth_test->flags |=3D ETH_TEST_FL_FAILED;
> +				if (adapter->flags & FLAG_HAS_AMT)
> +					e1000e_release_hw_control(adapter);
> +				netif_close(netdev);
> +			}
> +		}

[Severity: Medium]
Does this leave the PHY powered up when e1000e_open() fails?

During e1000e_open()'s error unwind, netif_running(netdev) is still true,
so e1000e_reset() skips e1000_power_down_phy().  netif_close() then
invokes e1000e_close(), which returns early because __E1000_OPEN is clear,
and the post-test if (!if_running) cleanup block at the end of
e1000_diag_test() is also skipped.

As a result, the closed interface keeps link advertised and prevents
e1000e_pm_runtime_idle() from suspending the device while a cable is
attached.  Setting if_running =3D false after netif_close(netdev) would let
the existing if (!if_running) block run e1000e_reset() with
!netif_running() to power down the PHY.

[Severity: Medium]
Should e1000e_release_hw_control() be called after netif_close(netdev)?

Calling e1000e_release_hw_control() here clears DRV_LOAD to hand hardware
control back to AMT firmware before netif_close() runs NETDEV_GOING_DOWN
and NETDEV_DOWN notifiers.  Because dev_ethtool() holds a runtime PM
reference across ops->self_test(), callbacks such as e1000e_set_rx_mode()
still read and write MAC registers after firmware handoff.

Dropping this call and setting if_running =3D false after netif_close()
would let the existing if (!if_running) block release AMT control after
netif_close() and e1000e_reset() complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220084649.8318=
9-1-zihengw03@163.com?part=3D1
