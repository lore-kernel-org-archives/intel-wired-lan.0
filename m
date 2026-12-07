Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D7A606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 21:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=r0DAZ8uo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CKhTStqF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB728405D1;
	Mon,  7 Dec 2026 21:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9twQ3gYbxPSR; Mon,  7 Dec 2026 21:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F34D405D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796680380;
	b=Yl5XWuFK56etZPOcAm/6FL21kC+HYl7GmI97oDDcMiizlH6/bUw5uSS9dnTCmONygNva
	 2QzDQJVlNzg1EdyDvDG6rNuCSVdaeg0CBRxX+MEQ01LDgaxpir6gc7hhI+jkGIqnhs23O
	 07hyzb+RuhQg2ESyA2PlAH5kjyhqhRJPN4vXjtWo4WnLKwCrsTqBSvDEk5fTQ1DuFnuSp
	 DBNM0bmjR3Ob6fShEWHk6dpU65h6Ln6bZIKQrLrvgVpAwGVB44zWfM7P5ttCA1q2D+izb
	 8fgtLp5Oc6bdeDq1Ya+FuC9MEyhARiMcMiobYEIKgXqUW/cDKLoFBCTs6LgJvcoOoqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2RsOnqnv2DqfrJRTdNNFA9+UTTHq99xHScZpMvXOr+A=;
	b=UhGFL09ggjS2EUzRAQ7JF85viiHQaVz0zhYcHIShIOHkEqI0xLPmH6Kzs0eoSJwutdu1
	 Xx8vcuyE4umRyU7X+nvLi56nraTftD3AVM3A70yWSoiA+sqb2ed6ng2aHM+xhvxDwax1S
	 NtU0rZqPvIqZx9C2nR/LVGUGiVy3jU++fx7+b0d6W/taZ02+tFeJC/TNufePaUCjbL4ex
	 VdbnyubjxeCtw1o3+qbm2fCz1gj2DKFJ6s0be3beWdOcnWodictVcEyo/HzDabzsNoZaG
	 w4PGKUqPNPCrbzKJt3jIQFX4hxO82Y60au5nlyAMkHhKWSLcTpP506zYj0ItjgClImA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CKhTStqF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796680380;
	bh=2RsOnqnv2DqfrJRTdNNFA9+UTTHq99xHScZpMvXOr+A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r0DAZ8uoDoLqBjDzHDGksXGF93lnHUyagmD4xT5XIqT214bCDpzXoyXM1jKE9mTpw
	 VResrDi5NmeSldxFB947vCd60F5QkvswI5WFdQ0qqMsTDaXn5Yy8ljsWWOjaoTqIIM
	 pJvj6r3ax1kNr/aqU5uomlgjp3fwFJFnB5YbB06WnJO0mjBTObhmIlbPDsAf/j09ge
	 Wco/ilXCT1f5ZBPC0ukec2UNWx8VyJMnk1DW02Jy21psVePIpRfVjV60H0BWYFKqMQ
	 VO3u6XOM1j2JQB6Z2awgSYcA5rcNgd6vSbgEg7t9Je3KuOhA2it7XGahYcICTc/4J6
	 qFrdRNyHafwFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F34D405D6;
	Mon,  7 Dec 2026 21:53:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C3E582FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:52:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9F58405D6
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhUrbfpHeOdr for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 21:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ECCA0405D1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::2a"
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 07 Dec 2026 21:52:55 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=CKhTStqF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::2a; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Received: from mta1.migadu.com (out-42.mta1.migadu.com
 [IPv6:2001:41d0:203:375::2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ECCA0405D1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:52:55 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=0Vw141tKgXgc/XuZaQvxXSxHD26CXMAfXwGVH8YwAno=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796680372; v=1; x=1797285172;
 b=CKhTStqFufhZafIzt9qrHHq9RBYCG7d4SSgw1TjYS8wmEbAoZ3dZbRaY0/TrIVhHKUe1fhx9
 ROesD5n99imUEk8dfD6KGqbLo8tZhR0SAKAKGw7mvkg5eG3ynS9kidPFcToYGwJNPSXYlAC3pFb
 jv3yA2sSzNeHRG/5E8dxgYPQ=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 8676a90dd030eadf;
 Mon, 07 Dec 2026 21:51:48 +0000
X-Mizu-Trace-ID: 8676a90dd030eadf
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a5d4b10-0b6d-46d5-8023-cd6321359d37@linux.dev>
Date: Mon, 7 Dec 2026 21:51:46 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: fix slow signal rise on SDPs
To: Maciek Machnikowski <maciej.machnikowski@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: maciek@machnikowski.net, netdev@vger.kernel.org,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
References: <20261207200637.151741-1-maciej.machnikowski@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261207200637.151741-1-maciej.machnikowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 20:06, Maciek Machnikowski wrote:
> When an SDP (Software Definable Pin) is configured as a periodic output,
> the driver already sets PIN_DIR (output) and PIN_FUNC (routing the pin
> to the timer's AUX output) in GPIO_CTL, but leaves TRI_CTL cleared. Per
> the hardware definition, TRI_CTL (bit 5) is meaningful only for single
> ended GPIOs configured as output and driven high: 0b tristates the pin,
> 1b drives it high.
> 
> With TRI_CTL cleared, the pin is driven low but tristated instead of
> driven high, so the high level comes only from the pull-up and the
> rising edge is slow. A device that timestamps this signal sees the
> rising edge late. The measured delay was ~6 us, and it depends on the
> board and the load on the line. This adds an offset and jitter between
> the PHC and the device that consumes the signal. Examples are a second
> NIC using EXTTS, a DPLL input or a measurement instrument.
> 
> The problem was found during development, while validating periodic
> output signal quality with an oscilloscope. It was not found by static
> analysis.
> 
> To reproduce, enable a 1 PPS periodic output on one of the SDPs, e.g.:
> 
>    testptp -d /dev/ptpX -L <pin>,2
>    testptp -d /dev/ptpX -p 1000000000
> 
> and probe the pin with an oscilloscope. The rising edge is delayed by
> ~6 us.
> 
> Set TRI_CTL, the only missing bit, whenever the pin is configured as an
> output, so it is actively driven high. TRI_CTL has no effect while the
> pin is driven low, so it is safe to set it also when the periodic output
> is disabled. With this change the rising edge delay drops from ~6 us to
> ~50 ns. This has no effect on pins that are not single ended SDPs, such
> as the differential 1PPS output.
> 
> This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware
> agnostic.
> 
> Fixes: 172db5f91d5f ("ice: add support for auxiliary input/output pins")
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Signed-off-by: Maciek Machnikowski <maciej.machnikowski@intel.com>
> ---
> v2:
> - always set TRI_CTL, also when disabling the output (Vadim)
> - add tested hardware to the commit message
> v1: https://lore.kernel.org/intel-wired-lan/20261201080620.149128-1-maciej.machnikowski@intel.com/
> 
>   drivers/net/ethernet/intel/ice/ice_hw_autogen.h | 1 +
>   drivers/net/ethernet/intel/ice/ice_ptp.c        | 3 ++-
>   2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> index 082ad33c53dc..1d538a04196c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> +++ b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> @@ -154,6 +154,7 @@
>   #define GLGEN_CLKSTAT_SRC			0x000B826C
>   #define GLGEN_GPIO_CTL(_i)			(0x000880C8 + ((_i) * 4))
>   #define GLGEN_GPIO_CTL_PIN_DIR_M		BIT(4)
> +#define GLGEN_GPIO_CTL_TRI_CTL_M		BIT(5)
>   #define GLGEN_GPIO_CTL_PIN_FUNC_S		8
>   #define GLGEN_GPIO_CTL_PIN_FUNC_M		ICE_M(0xF, 8)
>   #define GLGEN_RSTAT				0x000B8188
> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
> index 30bc2d8aed9e..10ff28e0bf5a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> @@ -1761,7 +1761,8 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
>   	wr32(hw, GLTSYN_AUX_OUT(chan, tmr_idx), val);
>   
>   	/* 4. write GPIO CTL reg */
> -	val = GLGEN_GPIO_CTL_PIN_DIR_M;
> +	/* TRI_CTL=1 drives SDPs high instead of tristating them */
> +	val = GLGEN_GPIO_CTL_PIN_DIR_M | GLGEN_GPIO_CTL_TRI_CTL_M;
>   	if (!!period)
>   		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
>   				  8 + chan + (tmr_idx * 4));

Tested this patch on E835-CCQDA1 with Tektronix scope, can confirm that
rising edge now within 50ns, while without patch it was 5-6us.

Tested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
