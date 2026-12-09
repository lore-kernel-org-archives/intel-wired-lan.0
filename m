Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D2E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hjph5QxB;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XMA6tiHh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCBF340386;
	Wed,  9 Dec 2026 15:44:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aBmui3DxiJ1r; Wed,  9 Dec 2026 15:44:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17617403AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796831074;
	b=DCxzhIElos97pwfe2ZZ8HRALOijBlBmQ/FzESvF6KDHSIS1VLwPoXqHDa6SfR6RKD5bD
	 M6zTY3nE24EgsX/heOB0PGsU2oFNWjVDa6JC+sIBH5hEK0mExgbfr1nXY4IMG0dgbSVx8
	 6+QToULJ6mPi3hqhH4gsog3PuHeKhuDt/vbxvl82gK02OZIuDF9Died6/OcMMQIWHc+BQ
	 EIT19gNcb7+oeO5ZmBCVc8pTyu4TEfVy24LMqZ3waavl/pqNgOAuN+2gxU8SVO98r8VAd
	 Y4rzoY4y/SQMWxnsPUbXgNoqfQbJ5XGDMBT/CZ9RSpVQ3gdFwZMPl73+p/bpzkK1jiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zOfvxKG4mWLAp0duCPe9KAhfs/vydAKxkwbhjzYrp8s=;
	b=cv4BvCvRgLpiqw3o9LKxFfj20AbhkSvj+VqeForSs/JPzW+1VK7yDc63IHh5pdhUjFlp
	 +tw93y40UmpSKbZQOLdezpNId6XxrCDUIbh5BCbzXemnfwWW6qNtu6G4bemX5bi+3Pb3A
	 uoZnwXRo6I1dG4cmy4DeTLPlxe2TvN6mBdA5lEW1dIeTxFiBdOBA62EpD5DeNF6vcTSYM
	 L+0iOYROflQvU76XF9Zf+hP68KXj9/Dqj+1p3aCb+DXrtzQ7Rdh/1wxeZ3rwvjHOtV+AN
	 a0mRFaXwQeEyXLZh4qjw5QoLUca4GnrbUTYODYObeaK7DFNfxuHKsKOI1sDbbp7WpoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796831074;
	bh=zOfvxKG4mWLAp0duCPe9KAhfs/vydAKxkwbhjzYrp8s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hjph5QxBfLaOfRA/UXVzo2b4oIocUyfWJBNSAPfr2ICu+3uB3nYDSXgdIDbeY29FU
	 ec43pvGpRRM2qK+IgMKfSrVMrEC7SeEOtutBlLZxpFYDrDQtLIG4ptUtRjJy0E22z6
	 8MNBmwue0NZb41GNo/qACVjLEcmA/5MLu20ZcV410j7vY3rvzfH7y30cQkt9EA1Eia
	 r5K/d6CzflV0amR2bS5hlBGr+2knGg2Xg9qm5UGhGzuXnueyUd+Tx69anHmDGNfJUK
	 GkVTBiqOzX8N6fduTBiiyNytV1poVYXS/X0Lw1Q/OtgJqyrG5/ceLpKIr9W3fzcHOq
	 aGnuIDjIERfAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17617403AA;
	Wed,  9 Dec 2026 15:44:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 505F1317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:44:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A83E608D4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c-W-NpjogqNE for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3181B608C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=XMA6tiHh
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3181B608C7
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:43:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1D1654E4184E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:43:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E7C4F601DE;
 Wed,  9 Dec 2026 15:43:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0672411ED1C2C; Wed, 09 Dec 2026 16:43:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796831001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=zOfvxKG4mWLAp0duCPe9KAhfs/vydAKxkwbhjzYrp8s=;
 b=XMA6tiHhXDd8+HiSPr+HbSA+IWwEcgCuW+Ax4qyKlvER5ezpw7gKBM7PL5LOade2TqJUmB
 jSH+2NgYlxdk7hGmR4TwoPdxL3vPC7jWPUV6m60QLNdVd+myC2jzC1bg0kYgSDoHa3r6CP
 Xgah1tRCzSdIATjTpV/EOOgFDcQkbRj7louEGjQXEk+EtE7dukN96CzSjarpU7LHGUfMcx
 ZkaPT+zfEzV3jtrLOiUm/PnYkuSofW4btUV1T3/azN/y8oIslV0vLpuzPs9ffq+HlYv/4Y
 Ktuqm85pk/sJXRhzZvMAkRReIlfZcPlOu28au/AWbh8jJs+FC3bBBi9BcueN3g==
Message-ID: <8c4c2d98-be7e-439a-bb55-fa51550edf36@bootlin.com>
Date: Wed, 9 Dec 2026 16:43:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 2/4] ixgbe: advertise symmetric pause only for
 full flow control
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259078@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259078@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ixgbe: X550EM setup_fc() callbacks still advertise Asym_Pause
>   for full FC
> - [Low] ixgbe: stale fallthrough comment in ixgbe_setup_fc_generic()
> --
> 
> commit fd0106ac299e96ff49c50a5285ced2e20c43df17
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> ixgbe: advertise symmetric pause only for full flow control
> 
> This commit separates ixgbe_fc_full from ixgbe_fc_rx_pause in
> ixgbe_setup_fc_generic() so full flow control advertises symmetric pause
> only, clearing the asymmetric pause bit.
> 
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> index 3ea6765f9c5d8..001578327f9dd 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> @@ -207,8 +207,6 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>>  		 * through to the fc_full statement.  Later, we will
>>  		 * disable the adapter's ability to send PAUSE frames.
>>  		 */
>> -	case ixgbe_fc_full:
>> -		/* Flow control (both Rx and Tx) is enabled by SW override. */
> 
> [Severity: Low]
> This comment still says it falls through to the fc_full statement, which is
> no longer true now that ixgbe_fc_rx_pause has its own break.

Missed the above comment, good point.

> 
>>  		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
>>  		if (hw->phy.media_type == ixgbe_media_type_backplane)
>>  			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
>> @@ -216,6 +214,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>>  		else if (hw->phy.media_type == ixgbe_media_type_copper)
>>  			reg_cu |= IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
>>  		break;
>> +	case ixgbe_fc_full:
>> +		/* Flow control (both Rx and Tx) is enabled by SW override. */
>> +		reg |= IXGBE_PCS1GANA_SYM_PAUSE;
>> +		reg &= ~IXGBE_PCS1GANA_ASM_PAUSE;
>> +		if (hw->phy.media_type == ixgbe_media_type_backplane) {
>> +			reg_bp |= IXGBE_AUTOC_SYM_PAUSE;
>> +			reg_bp &= ~IXGBE_AUTOC_ASM_PAUSE;
>> +		} else if (hw->phy.media_type == ixgbe_media_type_copper) {
>> +			reg_cu |= IXGBE_TAF_SYM_PAUSE;
>> +			reg_cu &= ~IXGBE_TAF_ASM_PAUSE;
>> +		}
>> +		break;
> 
> [Severity: Medium]
> Should ixgbe_setup_fc_backplane_x550em_a() and ixgbe_setup_fc_x550em() in
> drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c also be updated for
> ixgbe_fc_full?
> 
> Both callbacks still fall through from ixgbe_fc_rx_pause into ixgbe_fc_full
> and advertise both symmetric and asymmetric pause in IXGBE_KRM_AN_CNTL_1.
> On X550EM_a and X550EM_x backplane/KR adapters, full flow control remains
> indistinguishable from rx-only pause on the wire and disagrees with what
> ixgbe_get_link_ksettings() reports to ethtool.

Probably but I have no way of testing this :(

better leave it out I guess ?

Maxime

> 

