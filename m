Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CB0606A321
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 11:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Z9tPEaqv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+2NjFoF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D6F2810C6;
	Mon,  7 Dec 2026 11:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZaCVgzNLxceB; Mon,  7 Dec 2026 11:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6215810AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644738;
	b=Hit4YF5MZI37zGUVcHqhKOglSH5oyRhcFKfKMbEfytfMwk5iAktJ05vr3fWiQ/dLDw9o
	 vmsCWKXlqSqxLYqnSzbtjii+K5ncXCONI6xXpTHKtkOav/VcyJgNfuBJn/jZrlz1f/WjL
	 bm/168+VAjGDNDRVuj/czqiTfo2+NFumGsZVbCbepTHkSiS/WEHgT7G29BIVShSk9N5Z+
	 ca7PD8AsiOOWnjiE0ykznhKC55e5dhj63KWRYt1obDBkmW33zS5B+0FxqAMseQChVYVaf
	 2jM/Ipv7U46RmExxHVqLwlJuzS7edL0svUGJCwjfLHvAw75GvOCUsWyrE/3ChRPL6OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=O5xZ3tF7odo0zFlaLeM9MhqzidCnZPMU9Hs2fpWKHds=;
	b=tFTEJW8qZb4fkMTKCCS/zJCdaJh0myki0LT9C6X6hGEdUQMLLjnjiZEPpPNEuFpG7CPr
	 FCYp0ArbD05KHcWQHs8XYE6G1vUBaOieFSq1WwqATm/Ul/KeAZ5wKvx2Pf1+a3YR+cLPq
	 LHgWsqom4gq13BzBcYD7sacwB4CIBhfT41+I3MyT1ErlwgEjLGwUDyLeLI14PYuEf2W8A
	 JuUydwSBMfas2+nL4mlyDuG3/77qZ3GGClYxNYWzjd4ScTX9XAOAijt+PhoBEmXSmX+Fl
	 9MLj6CjBNXYvkSNrX8sNoVIj1ycFS2s9CidaCWf4c48clNrrNIyAsCTTF9n/tEBwxKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796644738;
	bh=O5xZ3tF7odo0zFlaLeM9MhqzidCnZPMU9Hs2fpWKHds=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Z9tPEaqvN8QezIBx46E6F7o9sBIb9ZMA7pI9xk5mJhY0ZkOWT5giyHL3YYxbU1Qi2
	 TRTGFROhztEjIkS1UI6dCEhCjm04HNQ7pN7K29ZT1A9ApkduhWYqo5F9S8xHTRG4Pl
	 88IwTPc/cbcPA24nRZpj3C25T0tDyn1K1v1mi4tPHD9A/N/SFyZQExOOuVD3CcTZl4
	 W/Dkw7iUru19saHgWEzsq+yoon0f8QrmnLp+cxM9fIiXQeWA7i1fr2lk9Krr0gf0Ce
	 2MJMNJbVyG5KxwNhvEx+hOZRVKOPC3lN+JG/Diu63XDQRTCxXrnFYj2eayICbHzOwk
	 sBfgCigbAe8wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6215810AD;
	Mon,  7 Dec 2026 11:58:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CEF695F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:58:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5ED314066E
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CTRvXKGQU3jv for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 11:58:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D95640549
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=d+2NjFoF
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3D95640549
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:58:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 730B34083E;
 Mon,  7 Dec 2026 11:58:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45D201F00936;
 Mon,  7 Dec 2026 11:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796644734;
 bh=O5xZ3tF7odo0zFlaLeM9MhqzidCnZPMU9Hs2fpWKHds=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d+2NjFoFVhcRtKf1pLSPsp0CGvm/45tTK2KSipxlKBoGOgjKK1w8xQil+zq0gMsvw
 Grt+bCgcMh48cX2wfEzWgng/3gIdLegrViJRgKnpC28arZ1DM+v1NkfGnR1uzxagSv
 rjXb6RHrgeTmVLXZLzjzeS/v0XIt4lCqfW2Jp8d315MlG4g/dlORrmkm7p+RLolvXK
 tDEjUUyU663XyMzYid926eX1fDIUI5gq3m3nFzZKMMnq7Z+4lLyUsWvHHWiRp1Myv8
 Epw4hgGVcOugNjC2DY5errz9b2kZIjMToml4VIOKphv/k2dB2WzeX6ZRMevt/6Axe8
 hGAJN2wWb0HNg==
Message-ID: <sashiko-outbox-253959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next] igb: report the EEE LPI counters in the
 ethtool statistics
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
References: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:58:53 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] igb: igb_update_stats() reads MAC EEE LPI counters on
  unsupported e1000_i354
- [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
  igb_clear_hw_cntrs_82575()
--

commit 13890fc938cd854d7091481d8845c86ea588e985
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

igb: report the EEE LPI counters in the ethtool statistics

This commit adds register definitions for the EEE Tx and Rx LPI counters
(E1000_TLPIC and E1000_RLPIC), reads them in igb_update_stats() on i350
and newer MACs, and exposes them via ethtool statistics.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 554652ea33bd7..e153b65e94c64 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -6943,6 +6943,11 @@ void igb_update_stats(struct igb_adapter *adapter)
>  		adapter->stats.b2ospc +=3D rd32(E1000_B2OSPC);
>  		adapter->stats.b2ogprc +=3D rd32(E1000_B2OGPRC);
>  	}
> +
> +	if (hw->mac.type >=3D e1000_i350) {

[Severity: Medium]
Should this condition exclude e1000_i354?

In enum e1000_mac_type, e1000_i354 comes right after e1000_i350, so
hw->mac.type >=3D e1000_i350 matches it as well.  Unlike i350, i210, and
i211, i354 does not implement the MAC EEE register block and instead
handles EEE in the external PHY (as in igb_get_eee() and igb_reset()).

Reading E1000_TLPIC and E1000_RLPIC on e1000_i354 accesses unimplemented
MMIO offsets on every stats update and can report invalid counts.
Matching only e1000_i350, e1000_i210, and e1000_i211 on copper media
would align this with the rest of the driver's MAC EEE paths.

> +		adapter->stats.tlpic +=3D rd32(E1000_TLPIC);
> +		adapter->stats.rlpic +=3D rd32(E1000_RLPIC);
> +	}

[Severity: Medium]
Do E1000_TLPIC and E1000_RLPIC also need to be cleared in
igb_clear_hw_cntrs_82575()?

igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() after link setup to
flush clear-on-read statistics registers.  Without clearing them there,
stale LPI counts from before probe or across a reset remain latched in
hardware and pollute adapter->stats on the first igb_update_stats() call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206115832.8577=
3-1-maxime.chevallier@bootlin.com?part=3D1
